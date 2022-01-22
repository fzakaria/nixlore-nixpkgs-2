From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto Fonts CJK fails to build
Date: Sat, 22 Jan 2022 18:06:24 +0000
Message-ID: <156180.c1019325206@nixpkgs.nixlore.dev>
In-Reply-To: <156180@nixpkgs.nixlore.dev>
References: <156180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156180#issuecomment-1019325206
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's [fetchzip](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix), it unpacks and then hashes.
