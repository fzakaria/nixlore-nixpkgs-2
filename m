From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:13:51 +0000
Message-ID: <224881.rc1257499733@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257499733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole/0002-Patch-and-remove-unsupported-commands.patch b/pkgs/tools/networking/pihole/0002-Patch-and-remove-unsupported-commands.patch
> @@ -0,0 +1,290 @@
> [...]
> +Date: Sat, 1 Apr 2023 19:17:19 +0100
> +Subject: [PATCH 2/3] Patch and remove unsupported commands
> +
> +Don't rely on sourcing the install script. Copy the required functions
> +(valid_ip and valid_ip6) to the script that needs it.
> +
> +Remove some unsupported maintenance commands, particularly the ones which
> +reinstall, update, and uninstall pihole. This is managed by NixOS, after all.

We should probably just exit those commands early so that people don't wonder where they went.
