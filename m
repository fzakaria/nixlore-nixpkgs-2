From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Tue, 03 Oct 2023 16:38:31 +0000
Message-ID: <254028.c1745346299@nixpkgs.nixlore.dev>
In-Reply-To: <254028@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#issuecomment-1745346299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is what now broke `netcdf` tests on *-darwin:
https://hydra.nixos.org/build/236807182/nixlog/4/tail
