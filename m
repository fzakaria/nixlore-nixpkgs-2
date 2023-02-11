From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup - OOM with 16GB RAM
Date: Sat, 11 Feb 2023 06:59:42 +0000
Message-ID: <215711.c1426640113@nixpkgs.nixlore.dev>
In-Reply-To: <215711@nixpkgs.nixlore.dev>
References: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711#issuecomment-1426640113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can generally recommend setting `zramSwap.enable = true;`
