From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 05 Jun 2023 20:51:02 +0000
Message-ID: <222142.c1577455269@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1577455269
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I'm relatively new to Nix, so take my perspective with a grain of salt. However, I do hold a particular viewpoint. I argue against the need to maintain 2 versions of TexLive. My reasoning is that the ability to pin versions allows us to revert back to any desired version when necessary, thus maintaining multiple versions concurrently seems redundant.
