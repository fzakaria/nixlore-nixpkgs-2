From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup - OOM with 16GB RAM
Date: Fri, 10 Feb 2023 19:58:41 +0000
Message-ID: <215711.c1426272366@nixpkgs.nixlore.dev>
In-Reply-To: <215711@nixpkgs.nixlore.dev>
References: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711#issuecomment-1426272366
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have only 1 G RAM per thread (my guess), this can happen with various packages.  Some are just expensive to build.
