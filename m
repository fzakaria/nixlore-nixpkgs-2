From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: don't overwrite openssl version
Date: Tue, 27 Apr 2021 13:36:59 +0000
Message-ID: <120608.c827612574@nixpkgs.nixlore.dev>
In-Reply-To: <120608@nixpkgs.nixlore.dev>
References: <120608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120608#issuecomment-827612574
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is moot after https://github.com/NixOS/nixpkgs/pull/108170. We should probably get rid of openssl_1_0_2 at some point and just have one openssl, at which point it will make sense to restructure this code anyways.
