From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Mon, 24 Oct 2022 06:29:44 +0000
Message-ID: <196624.rc1002919325@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.49c81f001cf2@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.49c81f001cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r1002919325
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -20,6 +20,16 @@ In addition to numerous new and upgraded packages, this release has the followin
>    built for `stdenv.hostPlatform` (i.e. produced by `stdenv.cc`) by evaluating
>    `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
>  
> +- The `polymc` package has been removed due to a rogue maintainer. It has been

May I ask why this is under the "highlights" section of our release notes? Yes, I fully agree that the incident is fairly unfortunate, but at the end of the day this is just a small leaf-package affecting a minority of NixOS installations, so it should be under "breaking changes" or "other notable changes" IMHO.
