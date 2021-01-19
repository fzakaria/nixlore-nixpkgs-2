From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [doc] fix shell.nix
Date: Tue, 19 Jan 2021 00:08:30 +0000
Message-ID: <109816.c762522876@nixpkgs.nixlore.dev>
In-Reply-To: <109816@nixpkgs.nixlore.dev>
References: <109816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109816#issuecomment-762522876
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
buildInputs = (x.buildInputs or []) ++ [ pkgs.xmloscopy pkgs.ruby ];
```
