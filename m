From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 09 Dec 2020 03:10:15 +0000
Message-ID: <102151.c741497222@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#issuecomment-741497222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can neither test nor fix the build for darwin. I added platforms = linux for now.

Platform is supposed to be set to what upstream supports. If a platform is broken you cannot test it please set broken to like ``broken = stdenv.isDarwin;``.
