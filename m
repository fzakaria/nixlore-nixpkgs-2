From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 22:13:00 +0000
Message-ID: <257733.c1872616204@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872616204
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow, my previous comment appears to have been deleted. So here's a new one based on it (with some updates)
> #### Module
> ##### Reviewed points
> 
>     * [x]  module path fits the guidelines
> 
>     * [x]  options have appropriate types
> 
>     * [ ]  options have default _-> not all of them_
> 
>     * [ ]  options have example
> 
>     * [x]  options have descriptions
> 
>     * [x]  No unneeded package is added to `environment.systemPackages`
> 
>     * [x]  `meta.maintainers` is set
> 
>     * [x]  module documentation is declared in `meta.doc`
> 
> 
> ##### Possible improvements
> 
>     * Add missing defaults to options (null if no default makes sense)
> 
>     * Add examples to options
> 
> 
> ##### Comments
> 
>     * Since it's a new module, there should probably be
>       an entry in the release notes.
> 
> 
> #### Package
> ##### Reviewed points
> 
>     * [x]  package name fits guidelines
> 
>     * [x]  package version fits guidelines
> 
>     * [x]  package builds on x86_64-linux
> 
>     * [x]  executables tested on x86_64-linux
> 
>     * [x]  all depending packages build
> 
> 
> ##### Comments
> 
> I ran the executable and got this error:
> 
> ```
> java.lang.UnsatisfiedLinkError: Can't load library: /nix/store/iym0anb6r2r3iqflwvmsr75a4yk40sv6-openjdk-headless-17.0.7+7/lib/openjdk/lib/libawt_xawt.so
>         at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2393)
>         at java.base/java.lang.Runtime.load0(Runtime.java:755)
> 
> # rest of the stack trace omitted for brevity
> ```

Oh I don't have this issue on my server (with the module enabled), I try to figure out where this come from.
