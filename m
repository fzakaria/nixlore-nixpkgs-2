From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-11
Date: Sun, 18 Jun 2023 07:19:10 +0000
Message-ID: <237233.c1596003123@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233#issuecomment-1596003123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `nixosTests.sway` hangs exactly since merging this PR, on both platforms.  It's blocking `nixos-unstable` channel.  [Example log](https://hydra.nixos.org/build/224439713/nixlog/2/tail).
  /cc maintainers: @primeos, @Synthetica9
  https://github.com/NixOS/nixpkgs/pull/238997
