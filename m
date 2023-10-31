From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx: init at 1.9.8
Date: Tue, 31 Oct 2023 10:00:02 +0000
Message-ID: <243622.r1705891992@nixpkgs.nixlore.dev>
In-Reply-To: <243622@nixpkgs.nixlore.dev>
References: <243622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243622#pullrequestreview-1705891992
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's a new naming convention for packages, which can be found [here](https://github.com/NixOS/nixpkgs/blob/cd3c88ad04b4fc98112dee77aa6eb356aa8419a5/pkgs/by-name/README.md).

Could you move the `default.nix` to the correspondingly `package.nix` location? Doing that, there's no need for the `all-packages.nix` addition, so you can remove it.
