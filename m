From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.CryptDES has unfree license?
Date: Wed, 24 Aug 2022 09:17:38 +0000
Message-ID: <188103.c1225455996@nixpkgs.nixlore.dev>
In-Reply-To: <188103@nixpkgs.nixlore.dev>
References: <188103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188103#issuecomment-1225455996
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I didn't know about the original BSD-4 license. [Debian explicitly states](https://www.debian.org/legal/licenses/) that this license can be in the main archive and hence is free. So I'd suggest to either switch the license to `bsdOriginal`, which would be a bit inaccurate, or to add a new license, say `bsdAdvertising`, and use this license for `Crypt::DES`, `Crypt::Blowfish` and `Crypt::IDEA`. All these packages have the same 3 clauses in the license. Let me know if I should prepare a PR with either of these changes.
