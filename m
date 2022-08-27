From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Sat, 27 Aug 2022 14:25:06 +0000
Message-ID: <188383.c1229202314@nixpkgs.nixlore.dev>
In-Reply-To: <188383@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#issuecomment-1229202314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it only uses gnutls for crypto.  (including parts that are not related to TLS or QUIC)
