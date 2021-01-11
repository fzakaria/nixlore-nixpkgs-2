From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.5.1.3 -> 4.5.2
Date: Mon, 11 Jan 2021 19:38:00 +0000
Message-ID: <109038.c758176877@nixpkgs.nixlore.dev>
In-Reply-To: <109038@nixpkgs.nixlore.dev>
References: <109038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109038#issuecomment-758176877
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: When we backport this to 20.09 please only backport the version change and not new features. Looking at the amount of changes it introduces it might be better to just apply https://github.com/coturn/coturn/commit/abfe1fd08d78baa0947d17dac0f7411c3d948e4d.patch
