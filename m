From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 1.05.1 -> 1.05.2
Date: Tue, 09 Feb 2021 19:44:41 +0000
Message-ID: <112550.c776194858@nixpkgs.nixlore.dev>
In-Reply-To: <112550@nixpkgs.nixlore.dev>
References: <112550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112550#issuecomment-776194858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112550` at 2c6572eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vkquake <https://gist.github.com/10fa53c286665d511d8bb3df6b3852b2>

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/games/quakespasm/vulkan.nix:44:3:
```
   |
44 |   meta = with lib; {
   |   ^
```
