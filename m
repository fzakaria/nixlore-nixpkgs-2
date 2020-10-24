From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-folder2channel: init
Date: Sat, 24 Oct 2020 03:40:23 +0000
Message-ID: <101524.c715667302@nixpkgs.nixlore.dev>
In-Reply-To: <101524@nixpkgs.nixlore.dev>
References: <101524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101524#issuecomment-715667302
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is reopened because I had packed an input method package, and the package needs to change some configure in nixos and rebuild OS to make sure everything goes well, such that this script is still helpful when developing a package need to change the configuration in NixOS.  

I temporally closed the PR, because I forgot to check whether this is solved or not in NixUI.md, which is mentioned in the issue, and make sure that this tool is needed for NixOS.  And the command `nix install -d` seems not to cover the scenario aforementioned. I am sorry for the inconvenience. 

Thanks.
