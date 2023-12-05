From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rblake3sum: init at 0.4.0
Date: Tue, 05 Dec 2023 18:05:37 +0000
Message-ID: <259337.c1841337877@nixpkgs.nixlore.dev>
In-Reply-To: <259337@nixpkgs.nixlore.dev>
References: <259337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259337#issuecomment-1841337877
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The package seems to have only one binary, rblake3sum; it could be set as meta's mainProgram.
> 
> Is this recommended? I always thought that `mainProgram` is useful when there's more than one binary only.

I think the error message when running `lib.getExe pkgs.rblake3sum` may clear this up:

> trace: warning: getExe: Package "rblake3sum-0.4.0" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
