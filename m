From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image_2_0: use finalAttrs, remove version,hash from inputs, remove patch version from attr
Date: Thu, 18 Jan 2024 14:41:58 +0000
Message-ID: <217164.r1829845266@nixpkgs.nixlore.dev>
In-Reply-To: <217164@nixpkgs.nixlore.dev>
References: <217164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217164#pullrequestreview-1829845266
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This removes a top level attribute `SDL2_image_2_0_5` which normally guarantees an entry in aliases.nix, but since it's most likely only used in nixpkgs, I'd give it a pass.

Result of `nixpkgs-review pr 217164` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- SDL2_image_2_0

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
