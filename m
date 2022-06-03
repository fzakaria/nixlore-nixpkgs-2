From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:46:55 +0000
Message-ID: <175919.c1145881703@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1145881703
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are using 2 spaces to indent nix files, this can easily be fixed with nixpkgs-fmt.

Thanks, I adapted my files, but it seems like it's not yet consistent across nixpkgs? 

> Please add pythonImportsChecks to everything.

I think that's a default? `pythonImportsCheckPhase` seems to be run for all packages in my builds.

> That should be a generic settings style configuration option.

I think that would be easy with JSON, TOML, etc, but as the config is full python code in this case, I don't really think it's worth the effort to try writing that from nix? :)
