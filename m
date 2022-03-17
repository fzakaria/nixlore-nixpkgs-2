From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nss: refactor into latest and esr
Date: Thu, 17 Mar 2022 15:42:55 +0000
Message-ID: <164511.c1070994399@nixpkgs.nixlore.dev>
In-Reply-To: <164511@nixpkgs.nixlore.dev>
References: <164511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164511#issuecomment-1070994399
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `firefox/common.nix`, `thunderbird` and similar: perhaps use the ESR version of NSS for ESR versions of these packages?  My understanding is that the ESR NSS is created primarily to support those, even though I don't recall any issues from us using newer NSS in there.
> 
>     * I'm not sure what version requirements are there in other packages, but I guess we'll see when we attempt to rebuild them – and switch to `_latest` where needed.  The most important dependents are chromium- and electron-based, perhaps?

Does chromium even use nss? When I looked into the package I only saw the DRM plugin using it.
`electron` I seem to remember though. I think I already broke something there once, when I did something with nss.
