From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: Ignore /no-cert-file.crt in NIX_SSL_CERT_FILE
Date: Sun, 11 Dec 2022 08:09:41 +0000
Message-ID: <205518.c1345486350@nixpkgs.nixlore.dev>
In-Reply-To: <205518@nixpkgs.nixlore.dev>
References: <205518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205518#issuecomment-1345486350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  It's not nice, but I currently don't see a better way (I haven't given it much effort).

Nit: if I were writing the code, I'd rather define a function returning the right thing instead of defining just `NO_CERT_FILE` and copy&pasting the code.
