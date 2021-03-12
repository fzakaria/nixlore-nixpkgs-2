From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix aarch64 build
Date: Fri, 12 Mar 2021 12:08:20 +0000
Message-ID: <116032.c797450528@nixpkgs.nixlore.dev>
In-Reply-To: <116032@nixpkgs.nixlore.dev>
References: <116032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116032#issuecomment-797450528
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At IRC, #nixos-aarch64, 12 March 2021 8:53, .:Ke:., asked:
"shouldn't that be stdenv.isx86_64 && is24"[?]

.:Ke:. well the harm it does, is it adds build time dep for x86 people that afaik will get omitted as runtime dep
.:Ke:. so build is like some milliseconds slower on hydra
