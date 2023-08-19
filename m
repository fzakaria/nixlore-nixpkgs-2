From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: julia_19
Date: Sat, 19 Aug 2023 11:54:05 +0000
Message-ID: <250172.c1684926873@nixpkgs.nixlore.dev>
In-Reply-To: <250172@nixpkgs.nixlore.dev>
References: <250172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250172#issuecomment-1684926873
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is also reproducible on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/julia_19.aarch64-linux, looks like the flaky tests that have been plaguing us for a long time.
