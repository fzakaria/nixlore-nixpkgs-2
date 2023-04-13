From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: Drop deprecated locations
Date: Thu, 13 Apr 2023 18:58:04 +0000
Message-ID: <226010.rc1165917207@nixpkgs.nixlore.dev>
In-Reply-To: <226010.rc1165787368@nixpkgs.nixlore.dev>
References: <226010@nixpkgs.nixlore.dev> <226010.rc1165787368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226010#discussion_r1165917207
X-GitHub-Login: ajs124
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

This could mention that the behavior can easily be reverted by setting some options… then again, I'm sure the 2 people that actually still need this will manage to figure it out.
