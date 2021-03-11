From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Thu, 11 Mar 2021 11:52:28 +0000
Message-ID: <113620.c796681871@nixpkgs.nixlore.dev>
In-Reply-To: <113620@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#issuecomment-796681871
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One quick question: would this be available for install also in a typical Linux (e.g.: Debian, Arch Linux, etc.)? I don't use NixOS and I see it has the `Built on platform(s)` checked only for `NixOS`, hence the question.

I usually do `nix-channel --update` to update the list of packages available...but so far this one doesn't come up 😎

```shell
[x80486uplink:~]$ uname -a 
Linux uplink 5.10.19-1-lts #1 SMP Fri, 26 Feb 2021 11:11:40 +0000 x86_64 GNU/Linux

[x80486uplink:~]$ nix-channel --update
unpacking channels...
created 1 symlinks in user environment
[x80486uplink:~]$ nix-env --install --prebuilt-only borgmatic 
error: selector 'borgmatic' matches no derivations

[x80486uplink:~]$ nix-env --query --available .*borgmatic*.
error: selector '.*borgmatic*.' matches no derivations
```
