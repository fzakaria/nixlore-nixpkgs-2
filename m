From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] root: 6.24.02 -> 6.24.06
Date: Wed, 01 Sep 2021 01:54:19 +0000
Message-ID: <136016.c909799088@nixpkgs.nixlore.dev>
In-Reply-To: <136016@nixpkgs.nixlore.dev>
References: <136016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136016#issuecomment-909799088
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on NixOS 21.05
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.20210717.b2f87e0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

BTW, since `ROOT::EnableImplicitMT()` is advertised in the [documentation](https://root.cern/doc/master/classROOT_1_1RDataFrame.html) of `ROOT::RDataFrame`, it would be a good idea to have `-Dimt=ON` and add `tbb` as a build input to make it work.
