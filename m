From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Tue, 01 Sep 2020 05:04:37 +0000
Message-ID: <96282.c684255545@nixpkgs.nixlore.dev>
In-Reply-To: <96282@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#issuecomment-684255545
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since the sources do not contain a vendor directory, you need to set a hash for vendorSha256:
> 
> Confused as to how you got this hash, can you show me the workflow?
> 
> Added the patch and vendoring deltas, can squash for final pull in if required.

You can use `lib.fakeSha256` or `stdenv.lib.fakeSha256` as the hash and build the derivation. It will then complain of a hash mismatch and give you the correct hash.
