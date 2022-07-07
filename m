From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Thu, 07 Jul 2022 20:43:19 +0000
Message-ID: <180348.rc916265942@nixpkgs.nixlore.dev>
In-Reply-To: <180348.r1032141403@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.r1032141403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916265942
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -118,6 +118,8 @@ Use `configure.packages` instead.
>  
>  - Add udev rules for the Teensy family of microcontrollers.
>  
> +- Add derivation for ocs-url with support for ocs:// URI.

I think news items are written for user-facing changes and major changes. Most packages don't get mentioned in a NEWS file. I would suggest omitting NEWS updates.
