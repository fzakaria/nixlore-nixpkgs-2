From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.19.0 -> 0.20.1
Date: Sun, 17 Apr 2022 04:06:32 +0000
Message-ID: <168781.c1100799068@nixpkgs.nixlore.dev>
In-Reply-To: <168781@nixpkgs.nixlore.dev>
References: <168781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168781#issuecomment-1100799068
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so about that footgun...

```
$ nix to-base16 sha256-3xIJkV/BC+qdMP2vsUr5wIwqzaz2uCV/j6VdC6uvzgY=
df1209915fc10bea9d30fdafb14af9c08c2acdacf6b8257f8fa55d0babafce06
$ nix to-base16 sha256-3xIJkV/BC+qdMP2vsUr5wIwqzaz2uCV/j6VdC6uvzgZ=
df1209915fc10bea9d30fdafb14af9c08c2acdacf6b8257f8fa55d0babafce06
```
