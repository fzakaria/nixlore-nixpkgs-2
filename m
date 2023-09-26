From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Discourse and Discourse plugins
Date: Tue, 26 Sep 2023 01:14:55 +0000
Message-ID: <257294.c1734683187@nixpkgs.nixlore.dev>
In-Reply-To: <257294@nixpkgs.nixlore.dev>
References: <257294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257294#issuecomment-1734683187
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes sense to introduce a package-structure like [signal-desktop](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/applications/networking/instant-messengers/signal-desktop) with a beta-package to move faster but letting the user decide features vs. stability? This could also make back-porting easier as things can be tested earlier.
