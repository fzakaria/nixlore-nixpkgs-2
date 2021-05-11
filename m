From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `solc` package fails during testing phase post build
Date: Tue, 11 May 2021 14:50:34 +0000
Message-ID: <122568.c838614089@nixpkgs.nixlore.dev>
In-Reply-To: <122568@nixpkgs.nixlore.dev>
References: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568#issuecomment-838614089
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Can you share your nixpkgs version?
2. This might be a known issue https://github.com/ethereum/solidity/pull/10286#issuecomment-797802015 . (which is caused by  z3 version difference)
