From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swhkd: init at 1.2.2
Date: Tue, 23 Apr 2024 09:21:10 +0000
Message-ID: <255374.c2071825902@nixpkgs.nixlore.dev>
In-Reply-To: <255374@nixpkgs.nixlore.dev>
References: <255374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255374#issuecomment-2071825902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oppose in favor of #306159 since that PR properly installs manpages.

~~I am going to cherry-pick that into this PR and then merge it.~~ Turns out there are more changes than I want to carry over to here, we are going to close this one instead.

> if people don't like the idea of adding an untested module to nixos, i can split off a pr that just adds the package.

We absolutely cannot merge a module that was never tested. No one can know if that even works as intended.
