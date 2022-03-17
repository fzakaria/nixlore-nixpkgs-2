From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Thu, 17 Mar 2022 10:36:33 +0000
Message-ID: <150880.c1070770838@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-1070770838
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still investigating but I think wapiti -> sslyze -> nassl may be a problem as it seems to be a security scanner that (I assume on purpose) depends on these old versions of openssl.

To detect old issues, legacy openssl is often required. `sslyze` is an extra requirement of `wapiti`. Thus, to some extent the scanner would still be usable.
