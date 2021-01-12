From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc_multi build input ignored
Date: Tue, 12 Jan 2021 18:30:42 +0000
Message-ID: <107504.c758852599@nixpkgs.nixlore.dev>
In-Reply-To: <107504@nixpkgs.nixlore.dev>
References: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504#issuecomment-758852599
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was originally introduced (#30975) to be consumed by nix-shell, and latter was originally purposed to hack on existing derivations [1] and those would usually use `stdenv`.

[1] https://nixos.org/manual/nix/stable/#idm140737322623888
