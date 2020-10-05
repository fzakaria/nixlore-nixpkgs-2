From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 18:00:29 +0000
Message-ID: <99615.c703793461@nixpkgs.nixlore.dev>
In-Reply-To: <99615@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615#issuecomment-703793461
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH we now have two Nix versions and one of them contains *unstable* features hidden behind a feature flag, so I agree with @andir here. While I like playing around with flakes and I'm fairly happy that we start to support this in `nixpkgs`, I'm afraid that this would send some kind of a wrong message - especially to newcomers.

I'm not a RM, but is there anything wrong with shipping another ISO with "experimental stuff" which uses e.g. `nixUnstable` by default?
