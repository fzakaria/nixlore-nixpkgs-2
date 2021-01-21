From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Thu, 21 Jan 2021 14:55:18 +0000
Message-ID: <108725.c764699358@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-764699358
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that is going to be tricky here is that sometimes kernel patches break with minor versions, sometimes with patch level releases.
So when you say this patch needs at least 5.8, I hope we can keep up with maintaining this patch :D
What if it continues to work with 5.8.x or 5.9.x (EOL'd, so no more updates here) but not an upcoming 5.10.x ?
