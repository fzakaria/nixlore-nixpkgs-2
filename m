From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 17:05:34 +0000
Message-ID: <245243.rc1293742168@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293430621@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293430621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293742168
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -368,54 +447,101 @@ The staging workflow is used for all main branches, `master` and `release-YY.MM`
> [...]
> 
> -The *Nixpkgs committers* are people who have been given
> -permission to merge.
> +## Commit conventions
> +[commit-conventions]: #commit-conventions
> 
> -It is possible for community members that have enough knowledge and experience on a special topic to contribute by merging pull requests.
> +- When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people’s installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from \@edolstra.

Oh yeah, I initially wasn't sure where it would fit, but now I'm realizing that `nixos/README.md` would be great: f22e4a3106260cdcc48f41f8f4cb483d9520a39e (of course, that document also desperately needs more content and a cleanup, but that's future work)
