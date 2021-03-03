From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 04:54:11 +0000
Message-ID: <114510.c789428180@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789428180
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Musl is not necessarily static, so pkgsMusl can be dynamic. I think pkgsStatic implies musl but only because glibc is bad at static linking. So I think pkgsStatic.pkgsMusl would be redundant but pkgsMusl.pkgsStatic would not be.
