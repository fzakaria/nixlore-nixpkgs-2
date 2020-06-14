From: "rtldg" <rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord 0.10.0 broken on master
Date: Sun, 14 Jun 2020 04:48:23 +0000
Message-ID: <90265.c643718070@nixpkgs.nixlore.dev>
In-Reply-To: <90265@nixpkgs.nixlore.dev>
References: <90265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90265#issuecomment-643718070
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libuuid` to `nativeBuildInputs` allows the package to build for me. I don't what changed to need this https://github.com/NixOS/nixpkgs/blob/dbdc5af9e8145dbc7ffe71cf1c7287d7497f1c16/pkgs/applications/networking/instant-messengers/discord/base.nix#L15
