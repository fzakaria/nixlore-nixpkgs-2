From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 10 Sep 2023 20:29:49 +0000
Message-ID: <241474.rc1320856854@nixpkgs.nixlore.dev>
In-Reply-To: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1320856854
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, libGLU
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flashprint";
> +  version = "5.6.1";
> +  src = fetchurl {

```suggestion
  version = "5.6.1";

  src = fetchurl {
```
