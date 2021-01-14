From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 14 Jan 2021 01:33:08 +0000
Message-ID: <101864.c759865754@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-759865754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that is because in order to evaluate `drv` variable you need to evaluate `drv` inside the string. Instead of interpolating `drv` Nix variable, just use `$out` environment variable. Or interpolate `placeholder "out"` Nix expression.
