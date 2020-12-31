From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 17:28:19 +0000
Message-ID: <108022.c753011171@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#issuecomment-753011171
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should be able to do:
> 
> ```
> nix-env -f . -qaP --xml --out-path --show-trace --meta > paths.xml
> ```
> 
> as a sanity check for evaluation

Thanks, just ran this and it evaluates successfully.
