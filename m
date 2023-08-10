From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: switch to using qt5
Date: Thu, 10 Aug 2023 14:42:20 +0000
Message-ID: <248367.c1673357208@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367#issuecomment-1673357208
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mohe2015, thanks for reporting the issue here over in https://github.com/NixOS/nixpkgs/pull/229480

if you want to check if this fixes it for you, you can try running this PR locally with:

```console
nix --extra-experimental-features 'nix-command flakes' run 'github:NixOS/nixpkgs/refs/pull/248367/head#anki'
```

Be warned, it'll take a bit to compile, rust is slow
