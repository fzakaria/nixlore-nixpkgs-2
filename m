From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Thu, 30 Sep 2021 11:34:46 +0000
Message-ID: <139534.c931240427@nixpkgs.nixlore.dev>
In-Reply-To: <139534@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#issuecomment-931240427
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann: out of curiosity, why is there an `hledger-lib_1_23` derivation now? Can't we just have one `hledger-lib` pointing to the latest version?

hledger is part of stackage. For packages in stackage the unsuffixed package name is the stackage version, the suffixed name is the newest version from hackage. We do this so that we profit from the fact that the versions from stackage are compatible.
