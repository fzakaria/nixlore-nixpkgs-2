From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: 2021-03-21 -> 2021-09-13
Date: Thu, 30 Sep 2021 16:50:21 +0000
Message-ID: <139980.c931493774@nixpkgs.nixlore.dev>
In-Reply-To: <139980@nixpkgs.nixlore.dev>
References: <139980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139980#issuecomment-931493774
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think home-manager's `release-21.05` branch is meant to be used with nixpkgs unstable: https://github.com/nix-community/home-manager/blob/ddeeb031fdf9b82e7a964bbe8a2df84c4546c2a1/modules/home-environment.nix#L440. It would be better to target home-manager's `master` branch instead.
