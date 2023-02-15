From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.quarto: add quarto dependency
Date: Wed, 15 Feb 2023 03:01:52 +0000
Message-ID: <215430.c1430683709@nixpkgs.nixlore.dev>
In-Reply-To: <215430@nixpkgs.nixlore.dev>
References: <215430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215430#issuecomment-1430683709
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better approach, thanks. Is this version what you had in mind?

```
> library(quarto)
> quarto:::find_quarto()
[1] "/nix/store/4d7b5np89g2hx3dmaiq2wzygwy45g476-quarto-1.2.335/bin/quarto"
> quarto_render("test.qmd")
...
Output created: test.html
```
