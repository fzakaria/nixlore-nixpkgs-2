From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] nghttp2: 1.49.0 -> 1.51.0
Date: Mon, 12 Dec 2022 19:03:44 +0000
Message-ID: <205776.c1347107717@nixpkgs.nixlore.dev>
In-Reply-To: <205776@nixpkgs.nixlore.dev>
References: <205776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205776#issuecomment-1347107717
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gdamjan Could you give more context to explain why the backport should be needed?

It seems to me that the option introduced with v1.50.0 is a workaround for servers not fully compliant with RFCs. So not really an issue with `libnghttt2` per se.

(I'm not against backporting this, just want to clarify the rationale behind it)
