From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Fri, 19 Feb 2021 13:13:37 +0000
Message-ID: <113635.c782066057@nixpkgs.nixlore.dev>
In-Reply-To: <113635@nixpkgs.nixlore.dev>
References: <113635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635#issuecomment-782066057
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work @talyz!
I have the following changes running successfully in production:
- config dir cleanup improvement
- Switch from unicorn to puma

Everything works just fine. The requested postgres change seems reasonable but I cannot really test it since I don't use that functionality of the module
