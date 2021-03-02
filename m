From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 14:51:22 +0000
Message-ID: <114787.c788963746@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-788963746
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> > @turion as a side note the agda test
> > https://github.com/NixOS/nixpkgs/blob/80308388cd77ee58823c9b6f24b46892cd359145/nixos/tests/agda.nix#L39
> > 
> > is almost certainly broken ever since standard library moved from having the name as `standard-library` to `standard-library-${version}`
> 
> No, it works without the version number as well:
> 
> ```
> $ agda -l standard-library -i . leftpad.agda
> Checking leftpad (/home/turion/elixir/nx_showcase/leftpad.agda).
> Unsolved metas at the following locations:
>   /home/turion/elixir/nx_showcase/leftpad.agda:5,8-11
> ```

Agda supports versioned libraries. It was just never used. https://agda.readthedocs.io/en/v2.6.1.3/tools/package-system.html#version-numbers
