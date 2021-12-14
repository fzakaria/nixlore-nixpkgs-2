From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: 2.14 -> 2.15.1
Date: Tue, 14 Dec 2021 18:34:08 +0000
Message-ID: <149948.c993866156@nixpkgs.nixlore.dev>
In-Reply-To: <149948@nixpkgs.nixlore.dev>
References: <149948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149948#issuecomment-993866156
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch The AESM daemon runs fine. `sgx-detect` is happy after manually linking `/dev/sgx_enclave` to `/dev/sgx/enclave`. Weird. Not sure why the device node changed, but this is unrelated to the SGX userspace code.

Good to merge from my end.
