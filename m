From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] lossless-cut: Init at version 3.23.7
Date: Sat, 27 Jun 2020 21:00:05 +0000
Message-ID: <91683.rc446566883@nixpkgs.nixlore.dev>
In-Reply-To: <91683.patch.30c67b348986@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev> <91683.patch.30c67b348986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683#discussion_r446566883
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut/default.nix b/pkgs/applications/video/lossless-cut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  yarnLock = "${src}/yarn.lock";
> +  packageJSON = "${src}/package.json";
> +
> +  meta = with stdenv.lib; {
> +    description = "The swiss army knife of lossless video/audio editing";
> +    license = licenses.mit;
> +    homepage = "https://mifi.no/losslesscut";
> +    maintainers = with maintainers; [ ShamrockLee ];

You need to add yourself to maintainers/maintainer-list.nix, preferably do that in a separate commit.
