From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 16:58:57 +0000
Message-ID: <181009.c1182015220@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1182015220
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fix for nixpkgs itself. You could temporarily reference its branch in your flake if you'd like to try it. Something like `inputs.nixpkgs.url = "github:hercules-ci/nixpkgs/module-specialArgs";`
