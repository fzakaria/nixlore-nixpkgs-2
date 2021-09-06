From: "Aegyo" <Aegyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Mon, 06 Sep 2021 22:55:56 +0000
Message-ID: <136751.r747432503@nixpkgs.nixlore.dev>
In-Reply-To: <136751@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#pullrequestreview-747432503
X-GitHub-Login: Aegyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136751` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- taoup

<hr>

`taoup --help` looks like it has some unintended output:
```
$ taoup --help
usage: /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup [arguments]
       /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup                    Display all fortunes and sections.
       /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup < --help | -h >    This help.
       /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup --whitetrash       Convert ANSI colors for light/white terminals.
       /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup --machine          Remove ANSI colors.
       /nix/store/7fyilmppfb39qvc93nv3lc6zqz1p68r1-taoup-1.1.13/lib/taoup/taoup --fortune          Convert output to fortune format (and lose colors).
```
Is the full path expected there? It looks a bit cluttered to me.

I've also commented on a couple of minor things in the code.

I'm new to nix, I hope it is ok for me to review things like this (and potentially have no idea what I am talking about).

This looks like an interesting program, thank you for packaging it :)
