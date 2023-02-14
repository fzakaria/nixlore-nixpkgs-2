From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-pages: 2.1.11 -> 2.1.12
Date: Tue, 14 Feb 2023 04:58:51 +0000
Message-ID: <216173.c1429117140@nixpkgs.nixlore.dev>
In-Reply-To: <216173@nixpkgs.nixlore.dev>
References: <216173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216173#issuecomment-1429117140
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: the following command works fine (the commit elm-pages was introduced) 

```
nix run "github:NixOS/nixpkgs?rev=35fc22e24879ca191403a923ea7f520593621a7d#elmPackages.elm-pages" -- build
```
