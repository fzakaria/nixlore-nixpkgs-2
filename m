From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Mon, 25 Jul 2022 19:44:53 +0000
Message-ID: <181478.c1194541742@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1194541742
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea in general, but I also don't trust the nginx config (parser), because I've wasted days of my life on how _exactly_ `add_header` works.
