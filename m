From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] linuxPackages.*: various fixes related to cross compilation
Date: Mon, 14 Feb 2022 02:00:02 +0000
Message-ID: <159925.c1038546254@nixpkgs.nixlore.dev>
In-Reply-To: <159925@nixpkgs.nixlore.dev>
References: <159925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159925#issuecomment-1038546254
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shall we also clarify the usage of `kernel.moduleBuildDependencies`, previously it only contains `libelf` for kernel 4.14+, however it is mostly passed as `nativeBuildInputs`, which does not seem appropriate, but `libelf` seems to be extraneous anyway.
