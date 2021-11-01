From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: unstable-2020-11-13 -> unstable-2021-10-28
Date: Mon, 01 Nov 2021 15:37:19 +0000
Message-ID: <143749.c956340275@nixpkgs.nixlore.dev>
In-Reply-To: <143749@nixpkgs.nixlore.dev>
References: <143749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143749#issuecomment-956340275
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the PR! 
PCSX2 has changed quite a bit lately (eg it doesn't have plugins anymore and whatnot) so you might want to clean up a bit the cmake flags it uses! A bunch of them are now unnecessary or deprecated, such as GTK3_API, PLUGIN_DIR and PACKAGE_MODE. 

We might want to clean those up before merging a version bump.
