From: "sullyj3" <sullyj3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.17.0 -> 0.18.0
Date: Sat, 30 Sep 2023 02:05:35 +0000
Message-ID: <255073.c1741629643@nixpkgs.nixlore.dev>
In-Reply-To: <255073@nixpkgs.nixlore.dev>
References: <255073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255073#issuecomment-1741629643
X-GitHub-Login: sullyj3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the idea behind `mainProgram` ?

It seems like `mainProgram` [determines which executable `nix run nixpkgs#oil` runs](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram). I was going to mention earlier that neither `ysh` nor `osh` really have higher status, but imo picking one arbitrarily to get that benefit is better than picking neither. Personally I'd prefer `ysh`, because that's the one I use more frequently.
