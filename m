From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: prevent bogus runtime dependency on gcc
Date: Thu, 11 Jun 2020 02:44:28 +0000
Message-ID: <90116.c642371967@nixpkgs.nixlore.dev>
In-Reply-To: <90116@nixpkgs.nixlore.dev>
References: <90116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90116#issuecomment-642371967
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also possible I should be using `${targetPackages.stdenv.cc}/bin` instead of `${stdenv.cc}/bin` here too?
