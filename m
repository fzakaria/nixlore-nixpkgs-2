From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:03:16 +0000
Message-ID: <245243.rc1293675861@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293025523@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293025523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293675861
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -0,0 +1,114 @@
> [...]
> +## Reviewing contributions
> +
> +### Individual maintainer list
> +
> +When adding users to [`maintainer-list.nix`](./maintainer-list.nix), the following
> +checks should be performed:
> +
> +- If the user has specified a GPG key, verify that the commit is

Yeah, this section was just moved from https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-individual-maintainer-list, I don't want to update it just yet, but that's a good future change.

Note that there is also some documentation in the `maintainers-list.nix` file itself.
