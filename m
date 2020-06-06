From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: enable more features
Date: Sat, 06 Jun 2020 12:14:23 +0000
Message-ID: <89639.c640050747@nixpkgs.nixlore.dev>
In-Reply-To: <89639@nixpkgs.nixlore.dev>
References: <89639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89639#issuecomment-640050747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped python3 support for now. My patch was incomplete because it also requires a `toPythonPackage` call in `python-packages.nix` to be consumable. I don't need it right now, so I just skipped it.
