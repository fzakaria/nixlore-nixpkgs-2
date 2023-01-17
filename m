From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Tue, 17 Jan 2023 19:13:58 +0000
Message-ID: <127902.c1385923372@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1385923372
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If clang keeps crashing we could give it a try with gccStdenv instead ... I imagine it would be a requirement to use `libgccjit`
