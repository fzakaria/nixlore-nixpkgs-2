From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package sets within derivations (i.e. `python3.pkgs`) are not spliced
Date: Wed, 16 Aug 2023 08:15:29 +0000
Message-ID: <211340.c1680164925@nixpkgs.nixlore.dev>
In-Reply-To: <211340@nixpkgs.nixlore.dev>
References: <211340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211340#issuecomment-1680164925
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh what are the costs of reverting it?

- moving all the helpers (then we can also start using `.overrideScope`)
- adjusting to `python3Packages` throughout 
- keeping the old way of working in place for a release or 2

Basically people willing to put in that effort.
