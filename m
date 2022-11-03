From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 16:47:07 +0000
Message-ID: <199243.c1302389078@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302389078
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coderfromhere So this would require making a `makeSetupHook` which would patch `go.mod` ~depending on Go versions (e.g. on 1.17 one would need to use `golang.org/x/sys v0.1.0`).~
