From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 14:59:55 +0000
Message-ID: <109569.c761826008@nixpkgs.nixlore.dev>
In-Reply-To: <109569@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#issuecomment-761826008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 can you help me understand what's causing this and how to fix it? I'm not a user of nixOS and I don't see either SHA256 in the file or even in the whole repository anywhere. Thank you!

The one hash is base64 encoded and you need just nix to get it.
