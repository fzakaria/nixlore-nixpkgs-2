From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious assertion about ostensibly-false programs.zsh.enable
Date: Sun, 04 Jun 2023 15:41:44 +0000
Message-ID: <235915.c1575615167@nixpkgs.nixlore.dev>
In-Reply-To: <235915@nixpkgs.nixlore.dev>
References: <235915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235915#issuecomment-1575615167
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh god, I understand why this is happening. I was setting up a nixos container with the clause 

```nix
          users.users.asf = config.users.users.asf;
```
inside the container, without the corresponding `programs.zsh.enable=true;` - arghhhhh.
