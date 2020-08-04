From: "Likivik" <Likivik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 19:02:18 +0000
Message-ID: <94073.c668770569@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668770569
X-GitHub-Login: Likivik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @heapslip Did you rebuild it with the fc-cache from the old fontconfig?

Any tips on how to do that would be much appreciated! 
Kind of new here. Couldn't find anything online. 
I did: `$ ls /nix/store/ | grep fontconfig-2.12.6-bin`
-> it returned 7 versions of `/nix/store/[HASH_HERE]/fontconfig-2.12.6-bin`
Then, with several of them, tried `$ /nix/store/[HASH_HERE]/fontconfig-2.12.6-bin/bin/fc-cache -fv`
Firefox still crashes on start. I'm clearly missing something...
