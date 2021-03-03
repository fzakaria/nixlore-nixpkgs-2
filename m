From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 05:40:06 +0000
Message-ID: <114510.c789449047@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789449047
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a minute, that makes no sense. Shouldn't pkgsStatic.pkgsMusl mean musl _and_ static? Does the pkgsMusl set "start over" and forget that it's still supposed to be static?
