From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Fri, 26 Aug 2022 11:07:47 +0000
Message-ID: <188383.c1228361693@nixpkgs.nixlore.dev>
In-Reply-To: <188383@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#issuecomment-1228361693
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's certainly possible to merge this way into one nix expression.  But I might also need ngtcp2 version kept in lock-step with knot-dns.  Until nghtcp2 development stabilizes.  So the overal code sharing opportunities don't seem significant.
