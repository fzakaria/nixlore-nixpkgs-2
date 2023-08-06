From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: modrinth-app
Date: Sun, 06 Aug 2023 07:49:14 +0000
Message-ID: <247468.c1666762036@nixpkgs.nixlore.dev>
In-Reply-To: <247468@nixpkgs.nixlore.dev>
References: <247468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247468#issuecomment-1666762036
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would be alright maintaining this; the current working derivation is [here](https://github.com/getchoo/nix-exprs/blob/main/pkgs/theseus.nix). i'm merging support for darwin now, so the only real issues i can see are with proper desktop integration (may be sorted by upstream soon) and possibly splitting the package into an unwrapped and wrapped version similar to `prismlauncher`.

i think we should wait for a final stable release though, since as it stands there are some pretty annoying bugs such as the onboarding being a bit broken on both linux and darwin
