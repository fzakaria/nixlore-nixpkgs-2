From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Sat, 04 Dec 2021 07:05:01 +0000
Message-ID: <119522.c985982008@nixpkgs.nixlore.dev>
In-Reply-To: <119522@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#issuecomment-985982008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the functionality of `--offline` is actually handled by `--no-patch` since https://github.com/NixOS/nixpkgs/commit/b27d18a412b071f5d7991d1648cfe78ee7afe68a so I dropped the [patch](https://github.com/NixOS/nixpkgs/files/7653506/0001-yarn2nix-Introduce-offline-option.patch.txt).
