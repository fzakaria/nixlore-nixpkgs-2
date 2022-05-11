From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 11 May 2022 15:05:05 +0000
Message-ID: <136998.c1123902174@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-1123902174
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the open-source version
> 
> wait, there is an open-source version?
> 
> when i try to compile jd without `JDClosed.jar` (etc) i get the error
> 
> ```
> Compiling 4610 source files to /build/jdownloader/bin
> /build/jdownloader/src/jd/plugins/AccountInfo.java:267: error: cannot find symbol
>         final long serverTime = br.getCurrentServerTime(-1);
>                                   ^
>   symbol:   method getCurrentServerTime(int)
>   location: variable br of type Browser
> ```

Yup, I've got a (slightly outdated) one here: https://github.com/vs49688/nix-repo/tree/master/pkgs/jdownloader

Once upstream's finished with their changes, I planned to submit it here for inclusion.

I think the main difference is that I'm using `build_standalone.xml` instead of `build.xml`.
