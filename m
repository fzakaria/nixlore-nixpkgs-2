From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Sat, 31 Jul 2021 09:38:43 +0000
Message-ID: <126141.c890320433@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-890320433
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a fresh install image and updated channels but still run into this problem, that's why I asked what to do :). Ultimately I see that I just needed to run what you suggested in initial post: 
`nix-store --repair-path /nix/store/rya2s79k5ncqbas09rwhq43lrbr4s3m0-mailcap-2.1.52`
