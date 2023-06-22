From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrangler is broken
Date: Thu, 22 Jun 2023 04:51:07 +0000
Message-ID: <235329.c1602006393@nixpkgs.nixlore.dev>
In-Reply-To: <235329@nixpkgs.nixlore.dev>
References: <235329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235329#issuecomment-1602006393
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it works. tried it too.
```
chebuya@laptop ~/d/ircworker> wrangler dev                                                                                                                                                                           
 ⛅️ wrangler 3.1.0 (update available 3.1.1)
-----------------------------------------------------
wrangler dev now uses local mode by default, powered by 🔥 Miniflare and 👷 workerd.
To run an edge preview session for your Worker, use wrangler dev --remote
⎔ Starting local server...
[mf:wrn] The latest compatibility date supported by the installed Cloudflare Workers Runtime is "2023-05-18",
but you've requested "2023-06-01". Falling back to "2023-05-18"...
[mf:inf] Ready on http://127.0.0.1:8787/
```
