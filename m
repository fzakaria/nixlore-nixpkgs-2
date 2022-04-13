From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 06:19:35 +0000
Message-ID: <161788.c1097602628@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097602628
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged the two modules in [calamares-nixos-extensions](https://github.com/vlinkz/calamares-nixos-extensions) into a single module, and added a new patch to make sure that user passwords are set without causing any errors. This should prevent the need for changing anything to do with generations, as only one is generated now. I'll upload new ISOs once they build
