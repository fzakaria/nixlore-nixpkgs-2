From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: follow symlink in --flake option
Date: Thu, 09 Mar 2023 10:04:05 +0000
Message-ID: <201493.c1461710974@nixpkgs.nixlore.dev>
In-Reply-To: <201493@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493#issuecomment-1461710974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I am not sure if this is even something we need and if the, however minor, added complexity is worth it. Sure it would be convenient to people who need this but in principle, it is just a workaround for a [niche issue](https://github.com/NixOS/nix/issues/8013) that user can trivially resolve by just calling `nixos-rebuild --flake "$(readlink -f whatever)"` themselves if they really need it.
