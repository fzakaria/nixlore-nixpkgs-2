From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux
Date: Sat, 29 Jul 2023 06:54:39 +0000
Message-ID: <245874.c1656579003@nixpkgs.nixlore.dev>
In-Reply-To: <245874@nixpkgs.nixlore.dev>
References: <245874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245874#issuecomment-1656579003
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard way to provide the configuration is to put your firmware files  and directory paths in a string separated by space.
In this case Nix adds another quotes in the string which causes the issue. 
I think with kernel config should be handled in standard way. No intelligence should be applied on this.
