From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Fri, 16 Apr 2021 04:41:06 +0000
Message-ID: <119510.c820901019@nixpkgs.nixlore.dev>
In-Reply-To: <119510@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#issuecomment-820901019
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we use the global nodePackages?
> 
> You mean add it to node-packages.json, and keep this derivation just to add the executable?

Had a go at doing this, but building it straight from nodePackages complains about missing `node-pre-gyp`, and overriding that adding it as a build input has mismatched versions of some dependencies, so it hasn't taken into account the lockfile. Too much effort for me to fix seeing as it's working as is.
