From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Split builtin packages into outputs
Date: Tue, 11 Jan 2022 21:07:15 +0000
Message-ID: <154649.c1010359568@nixpkgs.nixlore.dev>
In-Reply-To: <154649@nixpkgs.nixlore.dev>
References: <154649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154649#issuecomment-1010359568
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` results in the following errors:

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/monoid/.cache/nixpkgs-review/rev-3ca9ce2814f32819f1271426f2d4ad2fc17b0f58-2/build.nix
1 package built:
idris2

error: build log of '/nix/store/w0hnfpxr4xwflzyyysxmma7jm1i2j8wi-idris2-0.5.1.drv' is not available
error: build log of '/nix/store/rx9a4gh7byrwa1ymzm0fwy4gpjhbmjkk-idris2-0.5.1' is not available
$ nix-shell /home/monoid/.cache/nixpkgs-review/rev-3ca9ce2814f32819f1271426f2d4ad2fc17b0f58-2/shell.nix
```

I'm not exactly sure if that's a problem, what it means and what's wrong.
