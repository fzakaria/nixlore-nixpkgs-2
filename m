From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] masscan: add patch to fix resume functionality
Date: Tue, 07 Mar 2023 06:41:03 +0000
Message-ID: <219905.c1457627027@nixpkgs.nixlore.dev>
In-Reply-To: <219905@nixpkgs.nixlore.dev>
References: <219905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219905#issuecomment-1457627027
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case you should backport only the fix [commit](https://github.com/robertdavidgraham/masscan/commit/90791550bbdfac8905917a109ed74024161f14b3.patch) commit using `fetchpatch`. See 9ace1d895c246d5a6fa9a405897d40f64b5167cd for example.
