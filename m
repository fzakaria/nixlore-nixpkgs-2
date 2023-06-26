From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-23
Date: Mon, 26 Jun 2023 11:25:54 +0000
Message-ID: <239304.c1607268313@nixpkgs.nixlore.dev>
In-Reply-To: <239304@nixpkgs.nixlore.dev>
References: <239304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239304#issuecomment-1607268313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Not** blockers for merging:
- `relibc` regressed
  https://hydra.nixos.org/build/225154476/nixlog/30
  Maintainer: @aaronjanse
- [x] `cpeditor` regressed, probably triggered by cmake upgrade
  https://hydra.nixos.org/build/225270445/nixlog/2/tail
  Maintainer: @wineee
  #240037
- `lief` regressed, probably triggered by cmake upgrade
  https://hydra.nixos.org/build/225198306/nixlog/2/tail
  Maintainer: @Lassulus
