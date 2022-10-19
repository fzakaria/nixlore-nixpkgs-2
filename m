From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Wed, 19 Oct 2022 19:19:18 +0000
Message-ID: <196565.c1284466109@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1284466109
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's put this on hold while we wait for clarifications from @Ericson2314 regarding the `libgcc` package (https://github.com/iains/gcc-darwin-arm64/pull/99).

`graphite2`, the only package buildable on Darwin requiring this, doesn't seem to require it at all now (cc @sternenseemann, author of #123420).
