From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 30 Jun 2026 18:42:11 +0000
Message-ID: <205690.c4846857549@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4846857549
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, 442017 is basically a new feature. This seems to just be a case of broken structuredAttrs handling.
> 
> Update: yeah it was a package level type error

yes - it was nested list at:

https://github.com/NixOS/nixpkgs/blob/5aae93bd14717a5390bc1c0bcc3bdf417c60f970/pkgs/by-name/ro/rocksdb/package.nix#L76

it's now fixed, thanks @emilazy for pointing this out on matrix.
