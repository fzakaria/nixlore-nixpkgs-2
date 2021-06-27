From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [21.05] Staging next
Date: Sun, 27 Jun 2021 07:02:34 +0000
Message-ID: <128074.c869113333@nixpkgs.nixlore.dev>
In-Reply-To: <128074@nixpkgs.nixlore.dev>
References: <128074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128074#issuecomment-869113333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Sphinx build [regressed](https://hydra.nixos.org/build/146353092) on aarch64-linux, most likely due to the imagemagick updates.  I reproduced the problem on the community machine.  Many packages use it to build docs...
