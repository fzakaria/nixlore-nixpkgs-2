From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Mon, 07 Nov 2022 13:06:18 +0000
Message-ID: <199504.c1305589274@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1305589274
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I've completely missed this, thanks!

The only alternative way to set this was to set something like 1000 / rmem_in_mb , but this is complicated and horrible.
I'm going to remove the caddy settings for now and let people set it on their own, I think.
