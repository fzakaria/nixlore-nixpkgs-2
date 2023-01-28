From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Sat, 28 Jan 2023 08:49:41 +0000
Message-ID: <212328.c1407343245@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-1407343245
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog? just add nix comments when doing something unexpected

im more worried about the use of binaries and FHS. ideally we use clang_15 from nixpkgs, compile missing packages like cipd, and patch FHS paths. ideally...
