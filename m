From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: 3.24.21 -> 3.24.23
Date: Tue, 20 Oct 2020 09:08:07 +0000
Message-ID: <100621.c712708467@nixpkgs.nixlore.dev>
In-Reply-To: <100621@nixpkgs.nixlore.dev>
References: <100621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100621#issuecomment-712708467
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
>  wanted: sha256-rupq58016D38dpm+cWUZ+u/KNGxi54TdGjfZ35TAj1I=
>  got:    sha256-XYZNJINXoiUVRbM4ezWULeX2bkxmAT8JYutctvja4rE=
>```
>error output not helpful, I need to run `nix-prefetch-url` to know what is it.

Well, the «got» line also contains a hash that was obtained, and which can be used to specify the hash in the Nix expression.
