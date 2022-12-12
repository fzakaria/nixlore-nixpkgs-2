From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: fix linking issues with tests
Date: Mon, 12 Dec 2022 16:01:17 +0000
Message-ID: <205789.c1346789709@nixpkgs.nixlore.dev>
In-Reply-To: <205789@nixpkgs.nixlore.dev>
References: <205789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205789#issuecomment-1346789709
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense. Upstream also uses OpenSSL 1.1.

Were you able to run the hardware tests on an SGX machine?

It's also worth to run the AESM NixOS test. Unfortunately, that one is currently broken (fixed by https://github.com/NixOS/nixpkgs/pull/203449).

NB: Commit message should also have the prefix `sgx-sdk` 🙂
