From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package "Zotero" fails to install on aarch64-darwin
Date: Thu, 11 Nov 2021 00:16:36 +0000
Message-ID: <145438.c965878712@nixpkgs.nixlore.dev>
In-Reply-To: <145438@nixpkgs.nixlore.dev>
References: <145438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145438#issuecomment-965878712
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the derivation for Zotero in nixpkgs is only for linux hosts. If you're interested, you could try modifying this derivation to support macOS hosts as well (x86_64 for now, but it should work on aarch64 via Rosetta 2).
