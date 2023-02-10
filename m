From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Fri, 10 Feb 2023 21:38:03 +0000
Message-ID: <215664.c1426375279@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426375279
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libva1-minimal builds on unstable ( and on master )
```
nix build github:NixOS/nixpkgs/nixpkgs-unstable#libva1-minimal
```

so maybe try updating nixpkgs-unstable channel,

if issue persist, can you provide configuration to reproduce the issue ?
