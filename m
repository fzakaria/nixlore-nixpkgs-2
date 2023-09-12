From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 16:33:14 +0000
Message-ID: <254790.c1716062334@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1716062334
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, the rendering in the manual is the biggest talking point for now. We discussed something like
```
somevalue.[type=a].foo
   some option description for type a

   Type: int
   Default: 0
```

but this breaks for nesting, but maybe this is already an issue?

these nested types are used everywhere in disko. Just look at any example: https://github.com/nix-community/disko/tree/master/example

like here: https://github.com/nix-community/disko/blob/master/example/simple-efi.nix#L8
