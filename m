From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: openvscode-server
Date: Mon, 18 Oct 2021 19:54:24 +0000
Message-ID: <140344.c946113970@nixpkgs.nixlore.dev>
In-Reply-To: <140344@nixpkgs.nixlore.dev>
References: <140344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140344#issuecomment-946113970
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, let me try to find some time to poke around at it this week. My guess is that inserting the binary using `ESBUILD_BINARY_PATH` will be the way to go, and it might be easier/more reliable to compile esbuild in the derivation rather than trying to install a prebuild in one of the earlier phases and copy it through.
