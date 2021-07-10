From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leftwm: 0.2.7 -> 0.2.8
Date: Sat, 10 Jul 2021 06:44:24 +0000
Message-ID: <129501.c877580922@nixpkgs.nixlore.dev>
In-Reply-To: <129501@nixpkgs.nixlore.dev>
References: <129501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129501#issuecomment-877580922
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Through this issue leftwm/leftwm#415 we discovered that the nix package is missing postinstall wrapers for `leftwm-check` and `leftwm-command` binaries. 
Both are used in recent themes and to gather infos for issue reports, so it would be really nice, if you could update your install script accordingly would be great.

Would you like to have an actual issue opened? Or is this 'post-merge' comment sufficient?
(Just adding 'pings' as I don't know how active you are following merged PRs: @r-ryantm @Mic92)
