From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Tue, 19 Jul 2022 07:27:21 +0000
Message-ID: <108496.c1188697481@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1188697481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] some clang for `qtcreator`: https://hydra.nixos.org/build/184037130
- `simgrid` tests regressed by the "fix", so I unchecked it above
- [x] `python3.pkgs.galario`, also fails checks if the usual approach is applied; https://hydra.nixos.org/build/183501130
