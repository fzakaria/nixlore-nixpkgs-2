From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: add draco io plugin
Date: Fri, 08 Sep 2023 21:40:30 +0000
Message-ID: <254102.c1712254657@nixpkgs.nixlore.dev>
In-Reply-To: <254102@nixpkgs.nixlore.dev>
References: <254102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254102#issuecomment-1712254657
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that you last contributed to cloud compare @tpwrules May I ask you if you have an idea what I can do to troubleshot this issue ?

What I do not understand is that if I list the symbols in the library, it exists.
```
nix shell nixpkgs#draco --command nm -gD $(nix eval --raw nixpkgs#draco)/lib/libdraco.so.8.0.0 | grep _ZTVN5draco4MeshE
```
