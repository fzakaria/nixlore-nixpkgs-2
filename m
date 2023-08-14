From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Mon, 14 Aug 2023 07:41:18 +0000
Message-ID: <248496.c1676831102@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1676831102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some bigger regressions:
- [x] `opencv3` `opencv4`: some issue with C++ version  (all platforms)
  https://hydra.nixos.org/build/231540730
  https://hydra.nixos.org/build/231464517
  maintainer: @basvandijk
  bb945f3cea0f2d2fa2812381262fc90f6211730c
- [x] `python3Packages.rapidfuzz`
  https://hydra.nixos.org/build/231491195/nixlog/1/tail
  maintainer: @dotlambda
  https://github.com/NixOS/nixpkgs/pull/248826
- [x] `swift` (all platforms): possibly also C++ version issues
  https://hydra.nixos.org/build/231401105/nixlog/1/tail
  maintainers: @dtzWill, @trepetti, @dduan, @trundle, @stephank
  https://github.com/NixOS/nixpkgs/pull/250296
