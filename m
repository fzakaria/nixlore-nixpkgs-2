From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Sun, 30 Jul 2023 16:16:25 +0000
Message-ID: <245433.c1657211606@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657211606
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That also works, but I wonder if it would lead to the same maybe-works-but-only-incidentally problem happening on Darwin

I'm attempting to checking this now, but openmw won't build on darwin due to broken dependency.

`error: Package ‘mesa-23.1.3’ in /Users/danielperry/Developer/nixpkgs/pkgs/development/libraries/mesa/default.nix:362 is marked as broken, refusing to evaluate.`
