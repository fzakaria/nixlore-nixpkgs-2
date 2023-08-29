From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dig: fix nix run usage
Date: Tue, 29 Aug 2023 11:15:58 +0000
Message-ID: <252097.c1697244637@nixpkgs.nixlore.dev>
In-Reply-To: <252097@nixpkgs.nixlore.dev>
References: <252097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252097#issuecomment-1697244637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I should've used
```nix
dig = lib.addMetaAttrs { mainProgram = "dig"; } bind.dnsutils;
```
