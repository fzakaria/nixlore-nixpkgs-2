From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to craft an environment with overridden glibc
Date: Wed, 10 Aug 2022 14:05:17 +0000
Message-ID: <129595.c1210722995@nixpkgs.nixlore.dev>
In-Reply-To: <129595@nixpkgs.nixlore.dev>
References: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-1210722995
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noonien you may want `pkgs.buildPackages.gcc-unwrapped`, not `pkgs.gcc-unwrapped`
