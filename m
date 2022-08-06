From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoise-tts: init at 2.3.0
Date: Sat, 06 Aug 2022 06:44:51 +0000
Message-ID: <176924.c1207161130@nixpkgs.nixlore.dev>
In-Reply-To: <176924@nixpkgs.nixlore.dev>
References: <176924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176924#issuecomment-1207161130
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 176924` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
>     * tortoise-tts (python39Packages.tortoise-tts)
> 
> 
> 1 package built:
> 
>     * python39Packages.rotary-embedding-torch (python310Packages.rotary-embedding-torch)

tortoise-tts requires a NVIDIA gpu, so maybe that's why it fails building on your machine?
