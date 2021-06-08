From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: convert boot problems section to CommonMark
Date: Tue, 08 Jun 2021 03:15:17 +0000
Message-ID: <125608.rc647079578@nixpkgs.nixlore.dev>
In-Reply-To: <125608.rc646218561@nixpkgs.nixlore.dev>
References: <125608@nixpkgs.nixlore.dev> <125608.rc646218561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125608#discussion_r647079578
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
> @@ -0,0 +1,37 @@
> [...]
> +
> +: Boot into rescue mode (a.k.a. single user mode). This will cause systemd to start nothing but the unit `rescue.target`, which runs `sulogin` to prompt for the root password and start a root login shell. Exiting the shell causes the system to continue with the normal boot process.
> +
> +`systemd.log_level=debug systemd.log_target=console`
> +
> +: Make systemd very verbose and send log messages to the console instead of the journal.
> +
> +: For more parameters recognised by systemd, see systemd(1).

I merged into one definition.
