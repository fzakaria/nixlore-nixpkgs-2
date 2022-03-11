From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add cachix, hci to passthru.tests
Date: Fri, 11 Mar 2022 10:48:48 +0000
Message-ID: <163572.c1064996528@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572#issuecomment-1064996528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann but then how would you set `passthru.tests` on the correct `nix` package? If you don't do it mechanically, it has to be done manually; more process, more nuisance.
I think we could get rid of the `nixVersions.hercules-ci` alias by moving the version string in `nix-versions-overlay.nix` to yet another file, but that would spread out the solution across even more files.
