From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrangler is broken
Date: Mon, 12 Jun 2023 07:58:33 +0000
Message-ID: <235329.c1586785805@nixpkgs.nixlore.dev>
In-Reply-To: <235329@nixpkgs.nixlore.dev>
References: <235329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235329#issuecomment-1586785805
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !

I am not familiar enough with wrangler, but maybe the issue has been fixed ?

```
 nix shell nixpkgs#wrangler

[kirillvr@tsutenkaku:~]$ wrangler dev
 ⛅️ wrangler 3.1.0
------------------
wrangler dev now uses local mode by default, powered by 🔥 Miniflare and 👷 workerd.
To run an edge preview session for your Worker, use wrangler dev --remote

✘ [ERROR] Missing entry-point: The entry-point should be specified via the command line (e.g. `wrangler dev path/to/script`) or the `main` config field.


If you think this is a bug then please create an issue at https://github.com/cloudflare/workers-sdk/issues/new/choose

```
