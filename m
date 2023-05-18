From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libei: init at 1.0.0rc1
Date: Thu, 18 May 2023 11:59:22 +0000
Message-ID: <232421.rc1197731689@nixpkgs.nixlore.dev>
In-Reply-To: <232421.rc1197684056@nixpkgs.nixlore.dev>
References: <232421@nixpkgs.nixlore.dev> <232421.rc1197684056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232421#discussion_r1197731689
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libei/default.nix b/pkgs/development/libraries/libei/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "libei";
> +  version = "1.0.0rc1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "libinput";
> +    repo = "libei";
> +    rev = "0.99.1";

I was considering everybody everywhere would use the "released" instead of the tagged, but that [does not look true for FreeBSD Ports](https://www.freshports.org/x11/libei) -- which is the only one besides us releasing this now: https://repology.org/project/libei/versions
