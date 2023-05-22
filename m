From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Mon, 22 May 2023 08:22:11 +0000
Message-ID: <232679.c1556763410@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556763410
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we really need a fix here :) — were you able to find a convenient solution?

@RaitoBezarius we'd appreciate your review on https://github.com/NixOS/nixpkgs/pull/232969 or on https://github.com/NixOS/nixpkgs/pull/232705 ?

> (I still suffer from like 10 minutes long restart of home-manager due to this…)

@RaitoBezarius did you try to simply set `services.syncthing.services = {};`? In my PR (https://github.com/NixOS/nixpkgs/pull/232969) I suggest to simply document this.
