From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kaniko
Date: Thu, 16 Feb 2023 15:21:14 +0000
Message-ID: <216542.c1433255417@nixpkgs.nixlore.dev>
In-Reply-To: <216542@nixpkgs.nixlore.dev>
References: <216542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216542#issuecomment-1433255417
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test. And provide feedback.

You can use `nixpkgs-review` tool for that:
* https://github.com/Mic92/nixpkgs-review

> nix-shell -p nixpkgs-review
> nixpkgs-review pr 216654
> cd nixpkgs
> nix build .#kaniko
> ./result/bin/executor
