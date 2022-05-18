From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Wed, 18 May 2022 07:26:39 +0000
Message-ID: <117065.c1129665728@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-1129665728
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea was to fix this with https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-1113009606, but because of the splicing it is not possible to override derivations. Seems that in the end it broke cross-compilation as well.
