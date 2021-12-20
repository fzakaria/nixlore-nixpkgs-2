From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Mon, 20 Dec 2021 23:26:07 +0000
Message-ID: <146084.c998344971@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-998344971
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though I am pretty sure referring to another commit of nixpkgs is not allow?

It's IFD, which Hydra would not permit. An overrideAttrs would be better, and allowed on Hydra. This is my understanding after having spoken to @adisbladis on Matrix.
