From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Funkwhale package and module
Date: Wed, 10 Jan 2024 20:28:10 +0000
Message-ID: <114161.c1885667007@nixpkgs.nixlore.dev>
In-Reply-To: <114161@nixpkgs.nixlore.dev>
References: <114161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114161#issuecomment-1885667007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `pyproject = true` and add `poetry-core` into `nativeBuildInputs`. Building poetry packages is easy, don't use poetry2nix for production packages, that could end up in nixpkgs.
