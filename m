From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry2nix: regression due to change in nixpkgs Python packaging
Date: Thu, 27 Oct 2022 21:03:37 +0000
Message-ID: <198137.c1294059581@nixpkgs.nixlore.dev>
In-Reply-To: <198137@nixpkgs.nixlore.dev>
References: <198137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198137#issuecomment-1294059581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

33d12e5f0bcc61d8e12d07fd73ad981f0d42ab59 requires all expressions in `pythonXPackages` to be Python modules. Seems that since poetry2nix extends the set there is a regression there.

cc @adisbladis @K900
