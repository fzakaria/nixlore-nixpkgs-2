From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change owner of and update vimPlugins.nerdtree-git-plugin: init at 2020-09-11
Date: Tue, 03 Nov 2020 08:30:50 +0000
Message-ID: <97985.c720975005@nixpkgs.nixlore.dev>
In-Reply-To: <97985@nixpkgs.nixlore.dev>
References: <97985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97985#issuecomment-720975005
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @unclechu , I am a nix newbie, so I might have misunderstood things. I am using the release-20.09 channel and [it is still using the albfan fork](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/misc/vim-plugins/generated.nix#L2391). As you said in your initial post, it is very out of date and incompatible with the 'nerdtree' plugin in the same channel. I think this merge should fix the problem for the unstable channel, but the issue still persists for the 20.09 stable.

I was wondering, shouldn't we also apply this changes to the 'release-20.09' branch, to fix the issue in the latest stable channel. Because I would expect the packages in a stable channel to be compatible with each other.
