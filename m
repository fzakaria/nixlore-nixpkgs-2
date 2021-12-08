From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Wed, 08 Dec 2021 21:17:26 +0000
Message-ID: <149519.c989203110@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-989203110
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `configFile` has been copied to `/run` and used from there since ages ago: https://github.com/NixOS/nixpkgs/commit/642c8a8d8dae5047d5020578d36558a3dea465ce
