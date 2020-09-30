From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make slstatus able to patch from diff
Date: Wed, 30 Sep 2020 11:04:43 +0000
Message-ID: <96675.c701320757@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675#issuecomment-701320757
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @oxzi, as I said before, according to st which [you can look here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/st/default.nix) and dwm [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/dwm/default.nix) both do use postpatch and was able to patch if i give an input diff there, in nix.config.st.patches = [ diff here ]  or nix.config.dwm.patches = [ diff here ], based on both apps i'll do the same here to slstatus and hoped it able to patch, and of course those are not using the ./configure thingy cause yes you mention the philosopy, honestly i still don't know how to like 'sandboxing' this thing, if you were know how, just let me know.
