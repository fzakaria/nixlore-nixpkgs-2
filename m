From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Mon, 10 Jul 2023 19:23:01 +0000
Message-ID: <180872.c1629588244@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-1629588244
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this branch to the latest master. I tried to patch the current wpa_supplicant, but the patches don't apply cleanly and I don't have time to do a backport. So, unless someone does it, this will have to wait for version 2.11.

The good news is that now we have tests checking both WPA2 and WPA3: the tests will pass once wpa_supplicant bugs are fixed and this PR can be merged.
