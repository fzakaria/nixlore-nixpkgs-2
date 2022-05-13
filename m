From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine{Unstable,Staging}: 7.4 -> 7.8; winetricks: 20210825 -> 20220411
Date: Fri, 13 May 2022 10:55:54 +0000
Message-ID: <170943.c1125927146@nixpkgs.nixlore.dev>
In-Reply-To: <170943@nixpkgs.nixlore.dev>
References: <170943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170943#issuecomment-1125927146
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took out the big hammer and set my `nix.settings.cores` to 2 on my NixOS system for the occasion.

Since hydra was still happy building wine until now I figured I'd leave the `enableParallelBuilding` alone because the build should end up in the binary cache soon, but I can go either way.
