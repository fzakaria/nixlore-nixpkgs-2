From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add cachix, hci to passthru.tests
Date: Fri, 11 Mar 2022 10:21:10 +0000
Message-ID: <163572.c1064975403@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572#issuecomment-1064975403
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could just do something similar as with `llvmPackages` which is re-exposed in the `haskellPackages` set. Having it in `nixVersions` is, I think, bound to confuse someone down the line and avoids introducing all-new machinery.
