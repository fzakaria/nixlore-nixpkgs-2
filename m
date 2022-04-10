From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder ... failed to produce output path for output 'out' when building sytemd service
Date: Sun, 10 Apr 2022 19:42:20 +0000
Message-ID: <168112.c1094355704@nixpkgs.nixlore.dev>
In-Reply-To: <168112@nixpkgs.nixlore.dev>
References: <168112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168112#issuecomment-1094355704
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem lies with home-manager, here is the fix:
https://github.com/nix-community/home-manager/commit/66ffa7a0a6411c7c73a648bd0b426c73e2a14fa0

I am still rebuilding

EDIT: yes that was it
