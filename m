From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Mon, 28 Nov 2022 12:10:44 +0000
Message-ID: <202265.c1328970873@nixpkgs.nixlore.dev>
In-Reply-To: <202265@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#issuecomment-1328970873
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll repeat the problems and workarounds:
> 
>     * vkBasalt works perfectly fine, as long as it's in the environment. Problem: the checkbox to enable it appears regardless if it's in the environment. I don't know if this is solvable. Workarounds:
>       
>       * Edit the text that describes the option, to warn that it won't do anything if `vkbasalt` isn't in the environment
>       * Don't support vkBasalt at all (the checkbox will always be disabled)
> 
>     * `vkbasalt-cli` (a necessary dependency, Bottles doesn't launch without it) works as a library but not as an application. If I build it with Meson instead, then it works as an application but not as a library. Workarounds:
>       
>       * Find a way to make it work as both
>       * Remove it from `all-applications.nix`
> 
> 
> What do you propose?

By vkbasalt being in the environment you mean in the fhsEnv?
