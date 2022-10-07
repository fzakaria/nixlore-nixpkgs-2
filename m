From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 1.0a4 -> 0.24.0
Date: Fri, 07 Oct 2022 09:14:28 +0000
Message-ID: <194558.c1271334150@nixpkgs.nixlore.dev>
In-Reply-To: <194558@nixpkgs.nixlore.dev>
References: <194558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194558#issuecomment-1271334150
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks so much! I've been trying to get `withPackages` to work with my upgraded overlay, but if I tried to run the `hy` repl through a flake with a `hy` package, it would tell me it can't find the binary; I was hoping I'd have more luck with the official version!

It seems that there was an issue on how `hy.withPackages` was defined before. I rewrote the function and it should work now.

Can you try again?
