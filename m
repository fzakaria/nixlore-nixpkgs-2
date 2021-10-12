From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package major Minecraft server versions
Date: Tue, 12 Oct 2021 21:14:09 +0000
Message-ID: <140499.c941569964@nixpkgs.nixlore.dev>
In-Reply-To: <140499@nixpkgs.nixlore.dev>
References: <140499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140499#issuecomment-941569964
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related, but if your willing to use papermc instead(which I really recommend) I have an expression for all papermc versions here: https://gitlab.com/coffeetables/myrdd/-/blob/master/pkgs/papermc/default.nix.

You just have to update the .json file in that folder to get newer versions. You can just pass the mc version and papermc build number as an argument to the package.
