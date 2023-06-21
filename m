From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Wed, 21 Jun 2023 05:05:28 +0000
Message-ID: <232679.c1600078623@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1600078623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of changing `syncthing-init.wantedBy` to `syncthing.service` instead of `multi-user.target`?

Sounds good to me. https://github.com/NixOS/nixpkgs/pull/233386 is the place to add this..

> I feel like you should probably not enable the service if you only want to open ports. At least I definitely don't think that's the intended use case for `systemService = false;`.

Then what is the intended usecase for `systemService = false;` @ncfavier ? Perhaps the documentation for it could be improved a bit..
