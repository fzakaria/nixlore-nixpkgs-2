From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Wed, 10 Nov 2021 17:58:07 +0000
Message-ID: <144939.c965597134@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-965597134
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nassl` is a Python library which was primarily created for `sslyze` which is an SSL/TLS security scanner. It relies on an outdated OpenSSL to perform insecure negotiations, algorithms, etc. I agree that we should make sure other packages do not depend on it without an explicit opt-in. Still, it would be nice to allow for using `sslyze` without the warning that this package is insecure—this seems like a false conclusion, at least for the case of `sslyze`.
