From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find libffmpeg.so
Date: Fri, 20 Nov 2020 02:37:49 +0000
Message-ID: <104340.c730807834@nixpkgs.nixlore.dev>
In-Reply-To: <104340@nixpkgs.nixlore.dev>
References: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-730807834
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segfault turned out to be because my X server managed to get itself into a broken state, restarting `display-manager.service` fixed it.
