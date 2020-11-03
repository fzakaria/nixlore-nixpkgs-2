From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Tue, 03 Nov 2020 01:42:13 +0000
Message-ID: <101265.c720848976@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-720848976
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

honestly, i think this should all be reverted, and continued in another branch. 

EDIT: This has evolved over several years, and many users consume this in non-obvious ways. There's a nixos module, home-manager module, and wiki's which have code in which this does not play well with these changes.

At the very least, move this over to a different top-level attr, and allow some people some time to migrate over to the "new API" with some deprecation process similar to @LnL7  was saying.
