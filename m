From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Tue, 10 Nov 2020 10:33:37 +0000
Message-ID: <103287.c724615625@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-724615625
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try making enable-debug true all the time and setting `separateDebugInfo` to true ? Then check that the closure size of the non-debug outputs is still the same. More info on separateDebugInfo in the manual https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase and the wiki https://nixos.wiki/wiki/Debug_Symbols
