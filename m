From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using the `llmvPkgs_15.stdenv` toolchain
Date: Sun, 29 Jan 2023 14:13:08 +0000
Message-ID: <213144.c1407675099@nixpkgs.nixlore.dev>
In-Reply-To: <213144@nixpkgs.nixlore.dev>
References: <213144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213144#issuecomment-1407675099
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think now I understand a bit better. I guess what I am asking for is something similar to `pkgsLLVM.stdenv` but, better/explicitly documented, fully LLVM based, including the smaller tools like `llvm-ar` etc, and compatible with more recent versions of LLVM. The current pkgsLLVM defaults to LLVM11 which is *ancient* and doesn't cover the entire spectrum of LLVM tools.

Since I feel like I really need this in my life, I'll try to get something like this working, but I have like 2 days of nix experience, so it may take a while until I come up with something usable :sweat_smile:
