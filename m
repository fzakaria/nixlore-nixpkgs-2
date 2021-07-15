From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:21:33 +0000
Message-ID: <130310.c881048483@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881048483
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> suggestion:
> 
> ```diff
> -    packagePaths = builtins.map (l: "$out/${name}/" + l) includedLibs;
> +    packagePaths = builtins.map (l: "$out/${name}/" + l + "-${version}") includedLibs;
> ```

Will apply, though I am now concerned about the different behavior in NixOS, so maybe I am getting the libs from somewhere else DX
