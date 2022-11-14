From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.8.0 -> 4.9.0
Date: Mon, 14 Nov 2022 10:37:37 +0000
Message-ID: <194302.c1313455044@nixpkgs.nixlore.dev>
In-Reply-To: <194302@nixpkgs.nixlore.dev>
References: <194302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194302#issuecomment-1313455044
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it seems that this update broke ACME in my particular setup (wildcard cert, DNS-01 with CNAME's). Apparently a known issue: https://github.com/go-acme/lego/issues/1710

I'll try to look for a fix.
