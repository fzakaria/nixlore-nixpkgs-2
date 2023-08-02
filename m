From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: References to `pkgs` from `~/.config/nixpkgs/config.nix` produce infinite recursion
Date: Wed, 02 Aug 2023 02:59:12 +0000
Message-ID: <246676.c1661415612@nixpkgs.nixlore.dev>
In-Reply-To: <246676@nixpkgs.nixlore.dev>
References: <246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246676#issuecomment-1661415612
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-22.11 channel works, so I’m using that as a known good commit to do a `git bisect` on Linux.
