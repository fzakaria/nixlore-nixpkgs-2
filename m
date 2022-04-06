From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix cross-compilation not producing shared libraries
Date: Wed, 06 Apr 2022 12:23:39 +0000
Message-ID: <167395.c1090206457@nixpkgs.nixlore.dev>
In-Reply-To: <167395@nixpkgs.nixlore.dev>
References: <167395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167395#issuecomment-1090206457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did think about only applying when cross-compiling, but applying unconditionally seems generally better to me. It does cause a lot of rebuilds due to that though.

This is correct even if it causes rebuilds. Otherwise the patch gets forgotten and will not be removed or updated with the next update which is annoying for people that cross compile.

but I think this should go to staging-next.
