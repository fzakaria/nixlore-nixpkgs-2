From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Mon, 22 Apr 2024 10:16:18 +0000
Message-ID: <249080.c2069018066@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-2069018066
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking another look at this in the interest of [Spring Cleaning](https://discourse.nixos.org/t/its-issue-spring-cleaning-time-first-edition-2024/43793).

I think @lukegb's reasoning is sound, and the current somewhat inconvenient way is better than one that will silently fail to meet security requirements.

We can still consider an allowlist-style option in a future issue, but I'll close this for now.
