From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 04:48:07 +0000
Message-ID: <126990.c883884963@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-883884963
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @arcz and @SuperSandro2000 for the feedback! I started to address the comments. Changes are in commit 9907cf0ad2348473b44d6f967dd2c4b1b6f9022a. (I'll rebase once things are finalized)

Also note that I updated the version to [2.14](https://github.com/intel/linux-sgx/releases/tag/sgx_2.14), as it is the latest release.

I have yet to address the following:

- [x] try using `stdenv` instead of `stdenvNoCC`
- [x] use `nativeBuildInputs` 
- [ ] devendor the libs
