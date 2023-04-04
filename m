From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Tue, 04 Apr 2023 14:46:11 +0000
Message-ID: <218870.c1496103156@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1496103156
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meta: What's the right place to ask questions about the nix-cl code now that it's upstream?

I'm wondering how to apply patches to sbcl from the outside, e.g.

```
sbcl' = sbcl.overrideAttrs (o: { patches = o.patches ++ [ ... ]; })
```

... but without messing up what `wrapLisp` does to make `sbcl.withPackages` work...?
