From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyanrip: 0.8.0 -> 0.8.1
Date: Mon, 31 Jan 2022 12:30:08 +0000
Message-ID: <157357.c1025690692@nixpkgs.nixlore.dev>
In-Reply-To: <157357@nixpkgs.nixlore.dev>
References: <157357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157357#issuecomment-1025690692
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something `nixpkgs-update` can handle automatically? It's just a simple `fetchFromGitHub` package.

I think nixpkgs-update can handle `fetchFromGitHub` packages without adding `passthru.updateScript`.
- [nix-community/infra: infra/build02/nixpkgs-update.nix#L80](https://github.com/nix-community/infra/blob/61eaba980f8bffeec7c1d85ff17280d933f90ac7/build02/nixpkgs-update.nix#L80)
- [ryantm/nixpkgs-update-github-releases: loadMetaFromPath.nix#L22](https://github.com/ryantm/nixpkgs-update-github-releases/blob/e31b003d8edd400d06b718c717c19532585389f9/loadMetaFromPath.nix#L22)
- [ryantm/nixpkgs-update-github-releases: main.py](https://github.com/ryantm/nixpkgs-update-github-releases/blob/e31b003d8edd400d06b718c717c19532585389f9/main.py)

But I think your are faster than r-ryantm in both 0.7.0 -> 0.8.0 and 0.8.0 -> 0.8.1 so there is no chance for r-ryantm to open PRs for this package and thanks for keeping the package well-maintained :-)
