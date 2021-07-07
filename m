From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 2.47.2 -> 2.47.3
Date: Wed, 07 Jul 2021 18:17:05 +0000
Message-ID: <129560.c875824803@nixpkgs.nixlore.dev>
In-Reply-To: <129560@nixpkgs.nixlore.dev>
References: <129560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129560#issuecomment-875824803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should be updated `s/42/47/g`.

This should target `staging` branch due to amount of rebuilds.

Otherwise [changes](https://gitlab.com/graphviz/graphviz/-/blob/2.47.3/CHANGELOG.md#2473-2021-06-19) look okay:

- We do not use Python 2 and the Python package is [something else](https://github.com/NixOS/nixpkgs/blob/8978759e652355f0ccca661f352a937fd4c544b0/pkgs/development/python-modules/graphviz/default.nix).
- We do not use Perl (at least explicitly).
