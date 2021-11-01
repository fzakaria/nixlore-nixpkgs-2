From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix icon loading
Date: Mon, 01 Nov 2021 05:32:01 +0000
Message-ID: <144056.c955946356@nixpkgs.nixlore.dev>
In-Reply-To: <144056@nixpkgs.nixlore.dev>
References: <144056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144056#issuecomment-955946356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I would not expect this to work without `GDK_PIXBUF_MODULE_FILE` env var also being passed through the wrapper like `wrapGAppsHook` does.
