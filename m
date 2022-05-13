From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 13 May 2022 07:24:20 +0000
Message-ID: <153329.c1125737524@nixpkgs.nixlore.dev>
In-Reply-To: <153329@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#issuecomment-1125737524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failure in audiotube

Must be because aarch64 is still on GCC 9.3.0. See https://github.com/NixOS/nixpkgs/issues/108305 and https://github.com/NixOS/nixpkgs/pull/167726.
