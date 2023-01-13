From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 13 Jan 2023 19:04:23 +0000
Message-ID: <207567.c1382259901@nixpkgs.nixlore.dev>
In-Reply-To: <207567@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1382259901
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nyanloutre you suggest renaming `extraConfig` to `settings`? I only tested the manage command with `passwd` and it worked without the `nsenter`.
> 
> Always when possible, structured `settings` should be preferred against stringly `extraConfig`.

the extraConfig here is not a string. But it gets appended to the minimal config. Therefore I thought it would be better to name it `extra`. But sure i renamed it to settings.

If you tell me everything is as wanted, then I am going to split the commits into separate ones.
