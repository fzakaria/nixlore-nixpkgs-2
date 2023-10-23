From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 10:40:42 +0000
Message-ID: <260068.c1774914654@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1774914654
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any change, please also investigate if `pkgsCross.musl64.fd`, `pkgsStatic.fd` etc. work and produce the right (statically or dynamically linked) binary
