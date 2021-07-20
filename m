From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 20 Jul 2021 18:17:17 +0000
Message-ID: <126990.r710914321@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#pullrequestreview-710914321
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, thanks! I also wanted to add sgx support to nixpkgs to have full reproducibility for enclaves so I'll help to get this through.

If the sgxsdk derivation already builds ippcrypto I think we could have one derivation with two outputs to avoid double work.

A couple of cosmetic comments for now. I'll try it build the derivations and see how it goes.
