From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Onlykey package broken
Date: Sat, 20 Jun 2020 16:43:56 +0000
Message-ID: <91175.c647018859@nixpkgs.nixlore.dev>
In-Reply-To: <91175@nixpkgs.nixlore.dev>
References: <91175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91175#issuecomment-647018859
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `nixos/modules/hardware/onlykey.nix` should read `builtins.readFile` instead of `builtin.readFile`.

@cawilliamson are you interested in sending a PR with the fix?
