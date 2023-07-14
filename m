From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: in darwin, only run install_name_tool on Mach-O files
Date: Fri, 14 Jul 2023 11:35:27 +0000
Message-ID: <243440.c1635733451@nixpkgs.nixlore.dev>
In-Reply-To: <243440@nixpkgs.nixlore.dev>
References: <243440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243440#issuecomment-1635733451
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an `isMachO` helper in stdenv.

https://github.com/NixOS/nixpkgs/blob/974afd4a60a38ef72043ba3438c82f98e6cf3da9/pkgs/stdenv/generic/setup.sh#L339
