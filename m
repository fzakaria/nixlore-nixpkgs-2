From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic-qt: fix build with 3.2.1
Date: Mon, 27 Feb 2023 10:01:25 +0000
Message-ID: <218074.c1446036431@nixpkgs.nixlore.dev>
In-Reply-To: <218074@nixpkgs.nixlore.dev>
References: <218074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218074#issuecomment-1446036431
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight, thank you for this PR. I am facing a crash with this version as explained in https://github.com/GreycLab/gmic/issues/437
It might be a fftw issue or gmic issue. The recommendation from gmic dev is to build gmic with `-fsanitize=address` and using `make debug`. Could you help with this? Can I  modify the gmic default.nix to get it to do `make build`? Is that an option of mkDerivation?
