From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Tue, 17 Nov 2020 01:26:42 +0000
Message-ID: <98541.c728620775@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-728620775
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the testing this out. I'm trying to keep an eye on hydra but appreciate pings for things it might have broken.

> Can anyone else reproduce this? I'm on [986c2d3](https://github.com/NixOS/nixpkgs/commit/986c2d36da97856f392dd66d265b7646b32fa3b9). The build hosts are running macOS 10.14 and 10.15.

I'm trying on the same commit and this builds for me on 10.15 and 11, even after a few `--check` runs. The [hydra build](https://hydra.nixos.org/build/130404694) also passed.
