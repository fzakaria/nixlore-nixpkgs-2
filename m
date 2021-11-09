From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 15:16:20 +0000
Message-ID: <145193.c964247636@nixpkgs.nixlore.dev>
In-Reply-To: <145193@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#issuecomment-964247636
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@povik Please look at my previous comments. I don't understand this patch or how it's supposed to work. I would like an actual investigation of the failure.

That said, I admit I might be missing something obvious, but otherwise I'd much rather revert this patch so we can implement Darwin/aarch64-darwin support correctly in a way that's obvious and understandable. Thanks.
