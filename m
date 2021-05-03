From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Mon, 03 May 2021 17:17:27 +0000
Message-ID: <121400.c831404868@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-831404868
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, good point. That behavior is fixed in 1.8, and 1.8 is releasing soon. So I suggest either merging this without the openresolv dep, or waiting for 1.8 and backporting that to get good DNS behavior.
