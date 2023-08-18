From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use disallowedReferences instead of custom postFixup
Date: Fri, 18 Aug 2023 04:46:12 +0000
Message-ID: <247268.c1683347422@nixpkgs.nixlore.dev>
In-Reply-To: <247268@nixpkgs.nixlore.dev>
References: <247268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247268#issuecomment-1683347422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm right.  The built-in checking can't differentiate among outputs, and perl (script) in $dev is a plausible possibility, at least theoretically.
