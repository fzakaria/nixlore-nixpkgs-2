From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: Add alias `wormhole-rs`
Date: Tue, 31 May 2022 09:34:35 +0000
Message-ID: <175535.c1141902968@nixpkgs.nixlore.dev>
In-Reply-To: <175535@nixpkgs.nixlore.dev>
References: <175535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175535#issuecomment-1141902968
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the top of the file there is a comment:

```nix
# Add 'preserve, reason: reason why' after the date if the alias should not be removed.
# Try to keep them to a minimum.
# valid examples of what to preserve:
#   distro aliases such as:
#     debian-package-name -> nixos-package-name
```

Am I misunderstanding something? It even lists pretty much my exact use case as example
