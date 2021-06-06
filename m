From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 15:17:16 +0000
Message-ID: <125910.rc646147123@nixpkgs.nixlore.dev>
In-Reply-To: <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev> <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#discussion_r646147123
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -1,32 +1,29 @@
> [...]
> -
> -  src = fetchurl {
> -    url = "https://gitlab.com/interception/linux/tools/repository/v${version}/archive.tar.gz";
> -    sha256 = "0lqz89wsf9r5xdgflincysxg4l8fpgg5z8zczhhrg9s5787srfzi";
> +stdenv.mkDerivation rec {
> +  pname = "interception-tools";
> +  version = "0.6.6";
> +  src = fetchFromGitlab {

```suggestion
  version = "0.6.6";
  
  src = fetchFromGitLab {
```
