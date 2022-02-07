From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-supergenpass: use resholvePackage
Date: Mon, 07 Feb 2022 16:26:29 +0000
Message-ID: <157236.c1031661404@nixpkgs.nixlore.dev>
In-Reply-To: <157236@nixpkgs.nixlore.dev>
References: <157236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157236#issuecomment-1031661404
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good, but I'm failing to see the advantage over wrapProgram justifying the additional complexity. Fyi, I'd say [this package being a simple example of the use of resholve](https://github.com/NixOS/nixpkgs/blob/21e7625d6854a95d1ecb4e463a7f1e52513ad7b4/pkgs/development/misc/resholve/README.md?plain=1#L32-L33) would be a good enough motivation.
