From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade fails to build on darwin x86_64
Date: Wed, 27 Apr 2022 20:43:38 +0000
Message-ID: <170640.c1111465139@nixpkgs.nixlore.dev>
In-Reply-To: <170640@nixpkgs.nixlore.dev>
References: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640#issuecomment-1111465139
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That overlay overrides buildInputs

Do
```nix
buildInputs = oldAttrs.buildinputs or [] ++ lib.optionals ...
```
