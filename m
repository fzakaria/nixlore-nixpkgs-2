From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.CryptOpenSSLRandom: unbreak on aarch64-darwin
Date: Tue, 28 Mar 2023 22:39:01 +0000
Message-ID: <222011.c1487695756@nixpkgs.nixlore.dev>
In-Reply-To: <222011@nixpkgs.nixlore.dev>
References: <222011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222011#issuecomment-1487695756
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikroskeem

Just setting the env variable `OPENSSL_PREFIX = pkgs.openssl;` fixes the error and makes the build pass on my aarch64-darwin machine.

@wegank Can you reproduce that as well?
