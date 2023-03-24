From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slimserver: 7.9.2 -> 8.3.1
Date: Fri, 24 Mar 2023 10:34:08 +0000
Message-ID: <218674.c1482585802@nixpkgs.nixlore.dev>
In-Reply-To: <218674@nixpkgs.nixlore.dev>
References: <218674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218674#issuecomment-1482585802
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the package `perl534Packages.CryptOpenSSLRSA` in the `buildInputs`. Now the Shairtunes2 plugin seems to load fine. I don't know how to test that it works correctly thus. Do I need an Apple product for this? If so, unfortunately, I don't have one. So please try again @adamcstephens and lemme know how it goes.

As for the installed packages in the dockerfile,  `perl534Packages.CryptOpenSSLRSA` should indeed be the equivalent package to `libcrypt-openssl-rsa-perl` so I think we should be fine here. Thx for the link btw, that's a good hint of what we need to make that package works.
