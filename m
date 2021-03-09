From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Tue, 09 Mar 2021 03:51:55 +0000
Message-ID: <112264.c793342402@nixpkgs.nixlore.dev>
In-Reply-To: <112264@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#issuecomment-793342402
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> warning: attribute-typo
> A likely typo in `FCFLAGS` argument was found, did you mean `CFLAGS`?
> 
> Near pkgs/development/libraries/librsb/default.nix:43:3:
> 
> ```
>    |
> 43 |   FCFLAGS = [ "-fPIC" "-Ofast" ];
>    |   ^
> ```

Just to ensure there is no confusion, this is intended. `FCFLAGS` is the environment variable read by the Fortran compiler when configuring and compiling that chunk of code.
