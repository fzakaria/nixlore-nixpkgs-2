From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Mon, 02 Nov 2020 12:37:55 +0000
Message-ID: <101429.c720446416@nixpkgs.nixlore.dev>
In-Reply-To: <101429@nixpkgs.nixlore.dev>
References: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429#issuecomment-720446416
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably patch the rpath in the Mozilla wrapper as part of the Firefox build. I am still a bit irritated by the fact that this only occurs on LTO.
