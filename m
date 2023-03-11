From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5/qtwebchannel.nix: omit $bin output if cross
Date: Sat, 11 Mar 2023 04:59:18 +0000
Message-ID: <220316.c1464827028@nixpkgs.nixlore.dev>
In-Reply-To: <220316@nixpkgs.nixlore.dev>
References: <220316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220316#issuecomment-1464827028
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me clarify: QtWebChannel does not produce **anything at all** in $bin when cross-compiling.

This causes Nix to reject the build because the builder failed to create an expected output.
