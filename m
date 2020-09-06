From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "texinfo: patch cross-build in non-interactive build mode"
Date: Sun, 06 Sep 2020 07:33:42 +0000
Message-ID: <97218.c687716661@nixpkgs.nixlore.dev>
In-Reply-To: <97218@nixpkgs.nixlore.dev>
References: <97218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97218#issuecomment-687716661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have explicit `libintl` attribute, but I wouldn't dare to try this blindly without testing, as it's during bootstrapping already.
