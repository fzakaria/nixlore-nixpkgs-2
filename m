From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add libpulseaudio to LD_LIBRARY_PATH
Date: Thu, 15 Dec 2022 17:11:48 +0000
Message-ID: <205790.c1353420271@nixpkgs.nixlore.dev>
In-Reply-To: <205790@nixpkgs.nixlore.dev>
References: <205790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205790#issuecomment-1353420271
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any particularly useful information on the seg fault, but I can replicate it. It looks like it does not occur if I override `teams-for-linux` to use `electron_21` instead of `electron` though, so perhaps it's some bug in the Electron v22 release
