From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 13:02:18 +0000
Message-ID: <245243.rc1293430621@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293430621
X-GitHub-Login: minijackson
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

I think it's a bit weird to have this point in the "Commit conventions" section.
