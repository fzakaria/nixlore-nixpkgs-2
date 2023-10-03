From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Tue, 03 Oct 2023 08:24:48 +0000
Message-ID: <257792.c1744455146@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1744455146
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `nix` won't build on `*-darwin` (the default even)
  https://hydra.nixos.org/build/237037805/nixlog/3/tail
- [x] `python3*Packages.pycurl` looks the same:
    https://hydra.nixos.org/build/236840872/nixlog/2/tail
- [x] also `bind`
  https://hydra.nixos.org/build/236768741/nixlog/4/tail 
  
Probably resolved all these by downgrading libkrb5 again in db3429f8c7c4d
