From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs 21.05 failed to update nvidia cudatoolkit failed
Date: Mon, 22 Nov 2021 04:07:54 +0000
Message-ID: <146960.c975069879@nixpkgs.nixlore.dev>
In-Reply-To: <146960@nixpkgs.nixlore.dev>
References: <146960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146960#issuecomment-975069879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with how cudatoolkit is used but if it is added to systemPackages https://nixos.wiki/wiki/Cheatsheet#Upgrading_individual_packages_to_a_different_channel can be used

if it is a dependency to packages then you can use https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Packages
with the owner set to `nixos` and `branchname` set to `715f63411952c86c8f57ab9e3e3cb866a015b5f2`
