From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 15:37:50 +0000
Message-ID: <96576.c683306355@nixpkgs.nixlore.dev>
In-Reply-To: <96576@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#issuecomment-683306355
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making the changes! I pushed a few more changes:

* Simplified `postPatch` a bit.
* `nmap` should not be in `nativeBuildInputs`.
* Added skips for some tests, because they fail in the nix sandbox.
