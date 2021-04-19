From: "HexF" <HexF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading to Linux Kernel 5.10 destroys performance
Date: Mon, 19 Apr 2021 03:59:20 +0000
Message-ID: <119842.c822148870@nixpkgs.nixlore.dev>
In-Reply-To: <119842@nixpkgs.nixlore.dev>
References: <119842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119842#issuecomment-822148870
X-GitHub-Login: HexF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More discussion has resulted in a fix, of adding `boot.kernelParams = [ "intel_pstate=active" ];` to my configuration.nix
