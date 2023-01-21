From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.22.2 -> 0.22.3
Date: Sat, 21 Jan 2023 07:16:27 +0000
Message-ID: <211853.r1264597666@nixpkgs.nixlore.dev>
In-Reply-To: <211853@nixpkgs.nixlore.dev>
References: <211853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211853#pullrequestreview-1264597666
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Minor update (good bot)

Local build works, builds the right version, binary runs:

```
$ nix-build -A atlantis https://github.com/r-ryantm/nixpkgs/archive/81cdf19d09c5d57d2944e9cf1c9158ed950d29c3.tar.gz
$ ./result/bin/atlantis version
atlantis 0.22.3

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
