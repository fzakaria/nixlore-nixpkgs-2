From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use `pkgs.yarn2nix-moretea.linkNodeModulesHook`
Date: Mon, 20 Feb 2023 19:14:23 +0000
Message-ID: <217252.c1437447613@nixpkgs.nixlore.dev>
In-Reply-To: <217252@nixpkgs.nixlore.dev>
References: <217252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217252#issuecomment-1437447613
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip, @zimbatm! I might look into that (using `synp --source-file yarn.lock` to convert the lock file) once it's more appropriate for my use case:

- I don't know whether it puts `node_modules/.bin` on the path
- It's not in nixpkgs
- It only provides niv install instructions, but I'd rather not pull in yet another tool
