From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Tue, 19 Jan 2021 12:43:12 +0000
Message-ID: <109798.c762817471@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762817471
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it stays on this output even when I do
```nix-shell --pure -p mindustry -I nixpkgs=channel:nixos-unstable```
without `glew`.
