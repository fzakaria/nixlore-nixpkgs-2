From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol: 0.5.2 -> 0.6.0
Date: Wed, 02 Feb 2022 04:07:28 +0000
Message-ID: <148095.c1027555366@nixpkgs.nixlore.dev>
In-Reply-To: <148095@nixpkgs.nixlore.dev>
References: <148095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148095#issuecomment-1027555366
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jtojnar, I have rebased on the latest `nixos-unstable-small` branch and re-tested.
I also made the automake install fix be conditional on the upstream version, so that we are easily able to remove it whenever there is a new upstream release.

Could we please merge this? ddccontrol is quite broken without the nixos module fix contained in this PR.
