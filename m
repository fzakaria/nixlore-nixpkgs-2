From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 15:57:33 +0000
Message-ID: <100120.c707205058@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#issuecomment-707205058
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you've done with `${out}` is actually the interpolation syntax for nix. So that will likely fail eval. It's most simple to do `$out` for the bash variable.
