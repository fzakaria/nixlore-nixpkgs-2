From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Wed, 23 Jul 2025 00:44:59 +0000
Message-ID: <230289.c3105258957@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-3105258957
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of nix, we can see that modules are part of the same derivation, and trust them based on $out prefix, instead of trying to do something with signatures and hashes

Will this solve both reproducibility and trust issues?
Signatures won't work anyway, because if we use a static private key, then $UntrustedVendor can just... Use this static private key
