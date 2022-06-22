From: "cfitz25" <cfitz25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Wed, 22 Jun 2022 06:15:40 +0000
Message-ID: <176409.c1162688516@nixpkgs.nixlore.dev>
In-Reply-To: <176409@nixpkgs.nixlore.dev>
References: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409#issuecomment-1162688516
X-GitHub-Login: cfitz25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue and cant seem to get around it. I saw that partition-manager that had a similar issue of not asking for permission for me which worked after enabling it as a program.
```
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/n564hnvmn4589d6a6q9aylznk7nkvaky-bash-interactive-5.1-p16-dev
copying path '/nix/store/n564hnvmn4589d6a6q9aylznk7nkvaky-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.866.1f8d88087a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
