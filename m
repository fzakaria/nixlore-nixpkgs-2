From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 08:13:25 +0000
Message-ID: <133202.c895033007@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-895033007
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the nixkgs dev somebody mentioned that bower2nix also works with node-10
this is their overlay
```
bower2nix = super.nodePackages.bower2nix.overrideAttrs (oA: {
    nodejs = super.nodejs-10_x;
    buildInputs = [ super.nodejs-10_x ] ++ oA.buildInputs;
  });
```
do you think you could try with nodejs-10 ? (we should be able to find a more recent version of nixpkgs that has it)
