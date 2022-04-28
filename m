From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 16:47:04 +0000
Message-ID: <161788.c1112433968@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112433968
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems good. Also @davidak I tested all of the partition types successfully, and removed some that didn't work or caused issues, so on that end, everything should be fine now. So other than changing some default packages, am I missing any critical changes needed for release? Also after release, I plan to try to upstream some of the options that we are using patches for right now, as checking six patches with every new release really isn't ideal. For now should be fine though
