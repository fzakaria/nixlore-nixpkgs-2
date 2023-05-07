From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `mitscheme`
Date: Sun, 07 May 2023 20:38:46 +0000
Message-ID: <229784.c1537535554@nixpkgs.nixlore.dev>
In-Reply-To: <229784@nixpkgs.nixlore.dev>
References: <229784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229784#issuecomment-1537535554
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by 9aace434084bb67d7adcbb0fc0919f0ed84b777e, The texinfo package could be overridden in `pkgs/top-level/all-packages.nix` for mitscheme to use texinfo6
