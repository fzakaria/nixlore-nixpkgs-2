From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeronet does not start
Date: Sat, 17 Jul 2021 17:09:47 +0000
Message-ID: <130466.c881928746@nixpkgs.nixlore.dev>
In-Reply-To: <130466@nixpkgs.nixlore.dev>
References: <130466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130466#issuecomment-881928746
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is "normal": the default data directory is in the installation directory, which is of course read only. You can set it explicitly, or you could just enable the zeronet service, which takes care of everything, in your configuration.nix
