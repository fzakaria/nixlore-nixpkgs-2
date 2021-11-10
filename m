From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Wed, 10 Nov 2021 21:07:28 +0000
Message-ID: <145368.c965746243@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-965746243
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada 
Here is a tip: you can check compiler flags by passing `NIX_DEBUG=6;` to `mkDerivation`
