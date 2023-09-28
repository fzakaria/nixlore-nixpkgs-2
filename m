From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.5.0
Date: Thu, 28 Sep 2023 02:49:39 +0000
Message-ID: <257737.c1738361392@nixpkgs.nixlore.dev>
In-Reply-To: <257737@nixpkgs.nixlore.dev>
References: <257737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257737#issuecomment-1738361392
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jleightcap This is not necessarily blocked by the missing fasm.
The user always could easily install fasm locally with pip.
I built the fasm nix package, but weirdly enough, as I mentioned there,
only the binary, but not the python packages are installed,
although they are needed.
