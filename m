From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: Drop deprecated locations
Date: Thu, 13 Apr 2023 16:40:30 +0000
Message-ID: <226010.rc1165787368@nixpkgs.nixlore.dev>
In-Reply-To: <226010.patch.98c3d190b2bc@nixpkgs.nixlore.dev>
References: <226010@nixpkgs.nixlore.dev> <226010.patch.98c3d190b2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226010#discussion_r1165787368
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -123,6 +123,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `ssh` client tool now disables the `~C` escape sequence by default. This can be re-enabled by setting `EnableEscapeCommandline yes`
>  
> +- The `ssh` module does not read `/etc/ssh/ssh_known_hosts2` anymore since this location is [deprecated since 2001](https://marc.info/?l=openssh-unix-dev&m=100508718416162&w=2).
> +
> +- `sshd` does not read `~/.ssh/authorized_keys2` anymore since this location is [deprecated since 2001](https://marc.info/?l=openssh-unix-dev&m=100508718416162&w=2).

The `sshd.service`? Nobody runs the executable manually anyway.
