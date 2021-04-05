From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:53:03 +0000
Message-ID: <108366.rc607379463@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.8e82c8726ba2@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.8e82c8726ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607379463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix b/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ gobject-introspection lttng-ust json-glib zeitgeist dbus dbus-test-runner mir_1 curl unity-api gtest gmock properties-cpp ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_C_FLAGS=-Wno-error=deprecated-declarations"
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-declarations"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
