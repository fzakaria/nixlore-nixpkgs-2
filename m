From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined variable 'isPath' in pkgs/build-support/coq/meta-fetch/default.nix
Date: Thu, 18 Mar 2021 17:28:53 +0000
Message-ID: <116670.c802146547@nixpkgs.nixlore.dev>
In-Reply-To: <116670@nixpkgs.nixlore.dev>
References: <116670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116670#issuecomment-802146547
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I have updated Nix to the latest version (2.3.10)? I was able to work around it by changing my nixpkgs channel to nixos-20.09 and then updating the `nix` package. Installing the current version of the package works with Nix 2.3.10. Is there a way to make an assertion (for the whole `nixpkgs` repo) on the Nix version, if I should have in fact updated?

BTW, your fix works on both Nix 2.2.2 and 2.3.10.
