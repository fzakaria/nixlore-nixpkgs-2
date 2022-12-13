From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] sgx-sdk: fix linking issues with tests
Date: Tue, 13 Dec 2022 15:18:16 +0000
Message-ID: <205911.c1348781673@nixpkgs.nixlore.dev>
In-Reply-To: <205911@nixpkgs.nixlore.dev>
References: <205911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205911#issuecomment-1348781673
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 

I've verified:

- that the examples work on real SGX hardware
- that nixosTests.aesmd works
- that all packages build
