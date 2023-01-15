From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Sun, 15 Jan 2023 10:48:21 +0000
Message-ID: <207468.rc1070557563@nixpkgs.nixlore.dev>
In-Reply-To: <207468.rc1059439394@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev> <207468.rc1059439394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#discussion_r1070557563
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -93,6 +107,42 @@ in {
> [...]
> +          {manpage}`tmpfiles.d(5)`
> +          for the exact format.
> +        '';
> +      };
> +
> +      users = mkOption {
> +        description = mdDoc ''
> +          Per-user rules for creation, deletion and cleaning of volatile and

Now I understood - this adds both options. I updated the PR title and suggested a small change in the "global" user tmpfile option. Maybe you can include that, update the PR title and add a description to the commit message? Otherwise LGTM.
