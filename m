From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Wed, 25 Oct 2023 17:01:05 +0000
Message-ID: <251795.c1779694429@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1779694429
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PassiveLemon I'm not sure what u mean not work if you mean roblox doesn't open you can try using wine 8.17 with [this patch](https://github.com/flathub/io.github.vinegarhq.Vinegar/blob/master/patches/wine/segregrevert.patch) or wine-ge

Are you using Wine-ge through the Nix-gaming flake? That also fails for me but with
```
wine: could not load kernel32.dll, status c0000135
2023/10/25 12:58:03 discordrpc.go:21: Deauthenticating Discord RPC
2023/10/25 12:58:03 vinegar.go:113: roblox process: exit status 53
```

> my exprs for Vinegar

I'll give this a try

Seems your expression does work. Thanks for that
