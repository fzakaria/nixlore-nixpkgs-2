From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 19:15:16 +0000
Message-ID: <164317.rc828362216@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828280647@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828280647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828362216
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
>        ''}
>      ''; # */
>  
> +  makeJobScript = name: text:

I looked at https://github.com/NixOS/nixpkgs/pull/154154. It looks nice, but it hasn't had activity since januari 7th. I can't wait for that one to be worked on before I can do this PR, which is needed to work on an alternative to #120015 that will be easier to review/merge. #120015 is also stalled, probably because of hard to review/merge and maybe lack of time/motivation.
