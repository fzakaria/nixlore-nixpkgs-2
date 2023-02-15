From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea v1.17.3: "159 bad syscall" when running systemd pre-exec script
Date: Wed, 15 Feb 2023 10:15:47 +0000
Message-ID: <199234.c1431076542@nixpkgs.nixlore.dev>
In-Reply-To: <199234@nixpkgs.nixlore.dev>
References: <199234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199234#issuecomment-1431076542
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on channel [22.11](https://nixos.org/channels/nixos-22.11) and I'm experiencing this, has it been backported?


```
/nix/store/prsfpcqvfrvz5awdvcjb843p4pnzjbil-unit-script-gitea-pre-start/bin/gitea-pre-start: line 42: 2650806 Bad system call         (core dumped) /nix/store/rh6vgb8l7dzjsh7ybynz89vibr43aq72-gitea-1.17.4/bin/gitea migrate
```
