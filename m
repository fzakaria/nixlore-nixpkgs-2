From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Wed, 18 May 2022 13:43:21 +0000
Message-ID: <172928.c1130036021@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1130036021
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it would be fine (in terms of IFD or not) https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L240

I guess the next question is, is the package json different to upstream, and why not use `mkYarnPackage` and go a more DIY route?
