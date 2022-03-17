From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nss: refactor into latest and esr
Date: Thu, 17 Mar 2022 15:41:46 +0000
Message-ID: <164511.c1070993033@nixpkgs.nixlore.dev>
In-Reply-To: <164511@nixpkgs.nixlore.dev>
References: <164511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164511#issuecomment-1070993033
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > **cacert** still uses nss_latest, so we always have an up to date certificate store.
> 
> That's a little confusing sentence. It has a separately controlled version, and I think it only makes sense to update when the CA list changes, as seen on https://wiki.mozilla.org/NSS:Release_Versions

Yes, totally. What I meant by that is that the excellent cacert update script already checks if `nss_latest` is available and uses it, if it is. AFAIR it also checks if the output changed (or something like that) so you wouldn't even need to check the wiki page to know if something changed.
