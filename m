From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 23:33:44 +0000
Message-ID: <106983.c782950595@nixpkgs.nixlore.dev>
In-Reply-To: <106983@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#issuecomment-782950595
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I decided to make `go-ethereum` multi output in https://github.com/NixOS/nixpkgs/pull/113960 so this service doesn't need to pull in the entirety of `go-ethereum` in the runtime closure.
This reduces the service closure by roughly 200M.
