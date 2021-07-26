From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3 fails to build with musl
Date: Mon, 26 Jul 2021 09:59:19 +0000
Message-ID: <131557.c886556179@nixpkgs.nixlore.dev>
In-Reply-To: <131557@nixpkgs.nixlore.dev>
References: <131557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131557#issuecomment-886556179
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happens with `python38` and is fixed by disabling LTO. Will have to check if it ever worked with LTO may be just a case of disabling LTO with musl.
