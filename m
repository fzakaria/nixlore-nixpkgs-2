From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use --verbatim-files-from in dockerTools
Date: Mon, 20 Sep 2021 11:47:49 +0000
Message-ID: <137302.c922855111@nixpkgs.nixlore.dev>
In-Reply-To: <137302@nixpkgs.nixlore.dev>
References: <137302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137302#issuecomment-922855111
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's no failing case due to "/" being prepended to paths https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L569 and `layerClosure` also containing absolute paths starting with / https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L616
