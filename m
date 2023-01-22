From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 22 Jan 2023 21:35:29 +0000
Message-ID: <105910.c1399614892@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1399614892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kinda works for me. The table formatting is a bit off.

The 0s are from my config.

```
 ➜ nixos-rebuild list-generations
Generation  Build-date                               NixOS version          Kernel                   Configuration Revision
73                          Sun 2023-01-22 22:34:14                  23.05                  5.15.89                  0000000000000000000000000000000000000000000000000000000000000000                  (current)
72                          Sun 2023-01-22 20:25:42                  23.05                  5.15.89                  0000000000000000000000000000000000000000000000000000000000000000         
71                          Sun 2023-01-22 20:19:00                  23.05                  5.15.89                  0000000000000000000000000000000000000000000000000000000000000000         
70                          Sat 2023-01-21 23:40:38                  23.05                  5.15.88                  0000000000000000000000000000000000000000000000000000000000000000         
69                          Tue 2023-01-17 19:37:59                  23.05                  5.15.86                  0000000000000000000000000000000000000000000000000000000000000000         
68                          Tue 2023-01-17 02:07:50                  23.05                  5.15.86                  0000000000000000000000000000000000000000000000000000000000000000         
```
