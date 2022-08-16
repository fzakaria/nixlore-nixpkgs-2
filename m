From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awesome: fix luaModules using pkgs.lua instead of awesome.lua
Date: Tue, 16 Aug 2022 01:45:57 +0000
Message-ID: <186876.c1216051584@nixpkgs.nixlore.dev>
In-Reply-To: <186876@nixpkgs.nixlore.dev>
References: <186876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186876#issuecomment-1216051584
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, I just realized that `awesome` package has `passthru.lua`, which would make fixing bad `getLuaPath` way more elegant, one second..
