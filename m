From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.wayland does not compile
Date: Tue, 10 Nov 2020 13:45:37 +0000
Message-ID: <103193.c724710980@nixpkgs.nixlore.dev>
In-Reply-To: <103193@nixpkgs.nixlore.dev>
References: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193#issuecomment-724710980
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps there's something wonky with `propagatedBuildInputs` and static linking, might explain some of the libX11 missing libxcb symbols I encountered in another issue: https://github.com/NixOS/nixpkgs/issues/103279
