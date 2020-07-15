From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Wed, 15 Jul 2020 08:50:23 +0000
Message-ID: <93073.rc454894867@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454327773@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454327773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454894867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -749,6 +749,22 @@ in
> [...]
> +      description = ''
> +        List of packages containing <command>systemd-tmpfiles</command> rules.
> +
> +        All found files in
> +        <filename><replaceable>pkg</replaceable>/lib/tmpfiles.d</filename>
> +        will be included.
> +
> +        If a <filename>lib</filename> output is available, rules are searched there.

Yeah, let's refactor it to a more generic place as soon as there's more than 2 things trying to document it :-)
