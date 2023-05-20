From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.26.4+k3s1 -> 1.27.1+k3s1
Date: Sat, 20 May 2023 06:35:46 +0000
Message-ID: <231342.c1555708253@nixpkgs.nixlore.dev>
In-Reply-To: <231342@nixpkgs.nixlore.dev>
References: <231342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231342#issuecomment-1555708253
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the right thing to do long term is to have the update script be aware of all active supported channels.

I haven't had time to rewrite the update script for that, but I think that's the way to fix this.

For now, when there's major version changes we'll have to handle it manually. I'll open a new PR for this one.

I'll also try and share the builder between them since indeed, in this case it seems possible, and that definitely seems cleaner.
