From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sat, 26 Aug 2023 17:01:09 +0000
Message-ID: <251626.c1694410469@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694410469
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer, I'm not sure if this helps or not. This is how I confirmed meta information is correctly specified:

```
nix-repl> builtins.elemAt shellify.meta.maintainers 0
{ email = "daniel.rolls.27@googlemail.com"; github = "danielrolls"; githubId = 50051176; name = "Daniel Rolls"; }
```

I re-added the `6.topic: haskell` to get feedback from a Haskeller as requested.
