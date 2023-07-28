From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Fri, 28 Jul 2023 13:14:07 +0000
Message-ID: <245730.c1655666205@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1655666205
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, that I can reproduce!

Great, thank you!
 
> Looks like a general issue with buildFHSEnvBubblewrap. Maybe `"nixos"` should be added [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L46-L50), since it's a common path to have?

Is that something I can also add to my config, or does that need discussion with the Nix community?

Do you think I should close this issue?
