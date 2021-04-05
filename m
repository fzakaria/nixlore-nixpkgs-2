From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:50:40 +0000
Message-ID: <108366.rc607378705@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.d536c5f787c3@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.d536c5f787c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/url-dispatcher/default.nix b/pkgs/desktops/lomiri/url-dispatcher/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  buildInputs = [ ubuntu-app-launch glib mir_1 json-glib dbus-test-runner sqlite libapparmor dbus ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-declarations"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
