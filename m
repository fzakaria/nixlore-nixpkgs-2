From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Wed, 26 Aug 2020 02:14:17 +0000
Message-ID: <95903.c680418535@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-680418535
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell adhoc signatures are a hash of the contents of the binary and do not involve an identity, private key or any certificate chain. If so, there's no problem with reproducibility or distribution. My understanding is mostly based of a [description of adhoc signing on stack overflow](https://apple.stackexchange.com/a/317002) but I haven't found a more authoritative source.

I did a [quick test of linking on a DTK](https://gist.github.com/thefloweringash/9a4702575d28453d09b11850e37b29f5). If another DTK user is able to produce the same binary from the same sources it'd be good evidence that there's no machine local key.
