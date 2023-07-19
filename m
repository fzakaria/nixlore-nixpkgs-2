From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.emmet-ls: init at 0.3.0
Date: Wed, 19 Jul 2023 23:00:03 +0000
Message-ID: <178737.c1642872365@nixpkgs.nixlore.dev>
In-Reply-To: <178737@nixpkgs.nixlore.dev>
References: <178737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178737#issuecomment-1642872365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not want to add more packages to the unmaintainable pile nodePackages is right now. Please explore alternatives like mentioned above. 

The problem above is because emmet-ls is not properly maintaining their lock file.

https://github.com/aca/emmet-ls/pull/68

Also I created https://github.com/NixOS/nixpkgs/pull/244428 to improve the error message.
