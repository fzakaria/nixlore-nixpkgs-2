From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [21.11] nss_latest: init at 3.78; firefox{,-bin}: 99.0.1 -> 100.0; firefox-esr: 91.8.0esr -> 91.9.0esr
Date: Wed, 04 May 2022 09:25:54 +0000
Message-ID: <171423.c1117101236@nixpkgs.nixlore.dev>
In-Reply-To: <171423@nixpkgs.nixlore.dev>
References: <171423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171423#issuecomment-1117101236
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I'd rather not downgrade `nss` during release, even though I haven't seen any complaints about it when we did it on master.

So my approach would be leaving `nss` as-is and adding `nss_latest`. iirc that's what was done on 20.09 or one of those, as well.
