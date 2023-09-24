From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Sun, 24 Sep 2023 19:27:08 +0000
Message-ID: <254325.c1732650222@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1732650222
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GetPsyched Take a look at https://github.com/NixOS/nixpkgs/pull/257123 where I've added `openssl` to the `postman` derivation. I also have https://github.com/johnrichardrinehart/nixpkgs/tree/johnrichardrinehart/postman-10_18_6 which I'll open afterward which bumps the version to `10.18.6`: 
```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:johnrichardrinehart/nixpkgs/98e49bd7bb3c6f16b6d8cf736de9710012b28811\#postman
```
