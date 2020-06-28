From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] lossless-cut: Init at version 3.23.7
Date: Sun, 28 Jun 2020 00:04:40 +0000
Message-ID: <91683.rc446581137@nixpkgs.nixlore.dev>
In-Reply-To: <91683.rc446566883@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev> <91683.rc446566883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683#discussion_r446581137
X-GitHub-Login: ShamrockLee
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

The problem is that I added myself to the `maintainer-list.nix` in another new package commit waiting to be merged (i.e. #91270).
I don't know if it would cause conflicts.
