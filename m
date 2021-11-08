From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Mon, 08 Nov 2021 14:14:49 +0000
Message-ID: <144955.c963201761@nixpkgs.nixlore.dev>
In-Reply-To: <144955@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#issuecomment-963201761
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I've converted it to `pythonApplication`, but it seems like the issue with the same hashes still persists

You have to remove it from `python-modules.nix` and add it to `all-packages.nix`.

Also, move it from `python-modules` directory and move it to a normal application.
