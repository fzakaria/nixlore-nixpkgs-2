From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Wed, 16 Aug 2023 08:03:45 +0000
Message-ID: <248496.c1680148545@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1680148545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `libtensorflow` broke, apparently due to update of default protobuf
  https://hydra.nixos.org/build/231679140/nixlog/1/tail
  However, I noticed that more recent versions announced several security fixes; @abbradar (meta.maintainer): so perhaps it will be better to try updating first anyway?
  https://github.com/NixOS/nixpkgs/issues/250245
