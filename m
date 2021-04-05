From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:56:44 +0000
Message-ID: <108366.rc607380653@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.01986b4e640f@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.01986b4e640f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/dbus-cpp/default.nix b/pkgs/desktops/lomiri/dbus-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildInputs = [ boost libxml2 dbus process-cpp ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-copy"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
