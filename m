From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Fri, 01 Apr 2022 08:19:20 +0000
Message-ID: <166499.c1085586314@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-1085586314
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment. I meant *cross* and *remote*, so you comment applies. I understand that changing the `system` attribute should not be done based on the `--build-host` (or any other) switch, that's clear. Cross-building the `nixos-rebuild` script would require either changing the flake or requiring the flake to have `parameters` input as in #160061. I think that this would be too much complexity for what I think is currently a niche use case. The solution in #166502 is probably sufficient. At least for now.
