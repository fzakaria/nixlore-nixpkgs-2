From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill: allow to override jre/jdk easily
Date: Thu, 03 Mar 2022 01:57:23 +0000
Message-ID: <162471.c1057582396@nixpkgs.nixlore.dev>
In-Reply-To: <162471@nixpkgs.nixlore.dev>
References: <162471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162471#issuecomment-1057582396
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just 
```nix
(mill.override { jre = pkgs.jdk11; })
```
