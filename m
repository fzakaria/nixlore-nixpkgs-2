From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sun, 26 Mar 2023 15:47:02 +0000
Message-ID: <211603.c1484137015@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1484137015
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry yes, I asked elsewhere because for a moment I thought this wase messing up something.


As a workaround, everyone currently can use
```nix
shell = "${pkgs.zsh}/bin/zsh";

````
to bypass the assertion.
