From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply patch fixing crashes
Date: Tue, 03 May 2022 18:41:24 +0000
Message-ID: <171113.c1116437086@nixpkgs.nixlore.dev>
In-Reply-To: <171113@nixpkgs.nixlore.dev>
References: <171113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171113#issuecomment-1116437086
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure it wasn't a fluke for me, I evaluated `pkgs.xorg.xorgserver.patches` and verified that the second patch is indeed the one in this PR. I'm not sure why it would work for me, but not others. Perhaps the fact that I'm running an AMD GPU instead of an NVidia one?
