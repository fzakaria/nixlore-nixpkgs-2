From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.resolvelib: 0.5.5 -> 0.8.1
Date: Mon, 17 Jan 2022 15:02:38 +0000
Message-ID: <155380.c1014633761@nixpkgs.nixlore.dev>
In-Reply-To: <155380@nixpkgs.nixlore.dev>
References: <155380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155380#issuecomment-1014633761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `python-packages.nix` we do not allow multiple versions of the same package that could end up in the runtime closure. So, if pdm is used as a library (which is why it would go in `python-packages.nix`) there is no option but having one broken package.
