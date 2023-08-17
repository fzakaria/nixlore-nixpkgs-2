From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use disallowedReferences instead of custom postFixup
Date: Thu, 17 Aug 2023 21:40:24 +0000
Message-ID: <247268.c1683016033@nixpkgs.nixlore.dev>
In-Reply-To: <247268@nixpkgs.nixlore.dev>
References: <247268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247268#issuecomment-1683016033
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While my change works for the platforms I've tested, I think the existing code is more correct in that it doesn't make any assertions about the `dev` output, etc. where depending on Perl doesn't matter. Closing.
