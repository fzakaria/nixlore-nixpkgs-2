From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .
Date: Tue, 20 Dec 2022 20:41:23 +0000
Message-ID: <206469.c1360171684@nixpkgs.nixlore.dev>
In-Reply-To: <206469@nixpkgs.nixlore.dev>
References: <206469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206469#issuecomment-1360171684
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for not making it clear. It's not `environment.systemPackages`. You need to add the font packages to `fonts.fonts` (declared [here](https://github.com/NixOS/nixpkgs/blob/f37f1de42222107f8a5b97fd8579508a0abc8385/nixos/modules/config/fonts/fonts.nix#L55-L61))
