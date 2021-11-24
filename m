From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Wed, 24 Nov 2021 21:33:51 +0000
Message-ID: <146058.c978257167@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#issuecomment-978257167
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don't mind I'll also try the derivation with some toy enclaves that I use. I expect to be done with this by Thursday at the latest.

Sure, go ahead.

I just tested this PR with the remote attestation sample with `SGX_MODE=HW` using SGX AESM from [`sgx-psw`](https://github.com/veehaitch/nixpkgs/compare/sgx-sdk-improve-drv...sgx-psw) (going to open a PR as soon as this one is merged). It works fine 🙂
