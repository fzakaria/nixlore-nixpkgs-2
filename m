From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Thu, 19 Oct 2023 00:18:18 +0000
Message-ID: <259784.rc1364717293@nixpkgs.nixlore.dev>
In-Reply-To: <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1364717293
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "spice-autorandr";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "seife";
> +    repo = pname;

```suggestion
stdenv.mkDerivation {
  pname = "spice-autorandr";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "seife";
    repo = "spice-autorandr";
```
