From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nss: refactor into latest and esr
Date: Thu, 17 Mar 2022 11:07:24 +0000
Message-ID: <164511.c1070797688@nixpkgs.nixlore.dev>
In-Reply-To: <164511@nixpkgs.nixlore.dev>
References: <164511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164511#issuecomment-1070797688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `firefox/common.nix`, `thunderbird` and similar: perhaps use the ESR version of NSS for ESR versions of these packages?  My understanding is that the ESR NSS is created primarily to support those, even though I don't recall any issues from us using newer NSS in there.
- I'm not sure what version requirements are there in other packages, but I guess we'll see when we attempt to rebuild them &ndash; and switch to `_latest` where needed.  The most important dependents are chromium- and electron-based, perhaps?
