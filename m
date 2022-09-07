From: "astutecat" <astutecat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zld fails to build
Date: Wed, 07 Sep 2022 08:50:33 +0000
Message-ID: <189952.c1239099012@nixpkgs.nixlore.dev>
In-Reply-To: <189952@nixpkgs.nixlore.dev>
References: <189952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189952#issuecomment-1239099012
X-GitHub-Login: astutecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for filing a PR to fix the hash, it appears that in my hurry to include this update, I forgot to add `--unpack` to the nix-prefetch-url call I made. 

Apologies for the inconvenience, I'll be more careful next time and actually check stuff works before rushing to get a PR in.
