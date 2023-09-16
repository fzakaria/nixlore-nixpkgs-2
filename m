From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfile-language-server-nodejs: fix build
Date: Sat, 16 Sep 2023 19:29:52 +0000
Message-ID: <255259.c1722299504@nixpkgs.nixlore.dev>
In-Reply-To: <255259@nixpkgs.nixlore.dev>
References: <255259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255259#issuecomment-1722299504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think I should also add
> 
> ```nix
> passthru.updateScript = nix-update-script { };
> ```

I don't think that's needed. `nix-update` should work out of the box.
