From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vend: Use nix-community fork of vend.
Date: Tue, 04 Aug 2020 21:41:22 +0000
Message-ID: <94574.c668839202@nixpkgs.nixlore.dev>
In-Reply-To: <94574@nixpkgs.nixlore.dev>
References: <94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94574#issuecomment-668839202
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order of importance for me is:
* keep the 1:1 mapping between the repo and package name. It's annoying to go resolve layers of indirections.
* make the fork explicit

I would re-fork upstream into nix-community/vend, rename the repo to nix-community/nixpkgs-vend and update the README with a quick explanation about the fork. And then update nixpkgs and rename the package as well.
