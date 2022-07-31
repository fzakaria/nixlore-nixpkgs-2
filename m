From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 02:00:36 +0000
Message-ID: <181723.rc933913626@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933913626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, xz
> +, zstd
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dwarfs";
> +  version = "0.6.1";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.6.1";

  src = fetchFromGitHub {
```
