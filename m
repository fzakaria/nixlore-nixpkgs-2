From: "ashinkarov" <ashinkarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:14:09 +0000
Message-ID: <207183.c1367357530@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#issuecomment-1367357530
X-GitHub-Login: ashinkarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowanG077 I think most of the patches and scary replacements that you do on the nix side of things should be done on sac2c/stdlib side of things.  Don't treat sac2c as something fixed, change the build system so that it fits nix (which would be totally awesome).  Otherwise there will be constant incompatibility between sac2c and nix that somebody would have to maintain.
