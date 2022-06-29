From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.05] openssl_1_1: 1.1.1o -> 1.1.1p; openssl_3_0: 3.0.3 -> 3.0.4
Date: Wed, 29 Jun 2022 12:09:33 +0000
Message-ID: <178635.c1169902616@nixpkgs.nixlore.dev>
In-Reply-To: <178635@nixpkgs.nixlore.dev>
References: <178635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178635#issuecomment-1169902616
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `openssl-1.1.1p` bump broke some tests in [`thrift`](https://hydra.nixos.org/build/181721465).  100% reproducibility, confirmed on my machine, but apparently this didn't happen on nixpkgs master (!)  Perhaps maintainer @bjornfor could have a look?
