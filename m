From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Fri, 07 Jan 2022 18:21:36 +0000
Message-ID: <150880.c1007631322@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-1007631322
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still investigating but I think wapiti -> sslyze -> nassl may be a problem as it seems to be a security scanner that (I assume on purpose) depends on these old versions of openssl.
