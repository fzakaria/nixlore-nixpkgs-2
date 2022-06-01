From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-modules: inconsistent kernel versions: 5.15.z for 5.18.z
Date: Wed, 01 Jun 2022 16:55:47 +0000
Message-ID: <175776.c1143874834@nixpkgs.nixlore.dev>
In-Reply-To: <175776@nixpkgs.nixlore.dev>
References: <175776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175776#issuecomment-1143874834
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 8dcba104aa3, though content looks fine so the root cause might be from somewhere else. (Reverting that commit does allow me to do a nixos-rebuild)
