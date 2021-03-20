From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 stage-static-gcc-10.2.0 fails with missing assembler.
Date: Sat, 20 Mar 2021 23:18:38 +0000
Message-ID: <116260.c803477230@nixpkgs.nixlore.dev>
In-Reply-To: <116260@nixpkgs.nixlore.dev>
References: <116260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116260#issuecomment-803477230
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the following line enabled `nixos-rebuild` to do the right thing:

```
nixpkgs.localSystem = { config = "aarch64-unknown-linux-gnu"; system = "aarch64-linux"; };
```
