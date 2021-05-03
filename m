From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Mon, 03 May 2021 19:11:28 +0000
Message-ID: <121400.c831471873@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-831471873
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danderson 

> So I suggest either merging this without the openresolv dep, or waiting for 1.8 and backporting that to get good DNS behavior.

I've dropped the openresolv dependency and retested. Looks good as well.
