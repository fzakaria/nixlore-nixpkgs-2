From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Fri, 08 Apr 2022 21:32:11 +0000
Message-ID: <167113.c1093376715@nixpkgs.nixlore.dev>
In-Reply-To: <167113@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#issuecomment-1093376715
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave the beta package a try:
> 
> ```shell
> $ nix log /nix/store/r93w6lwgmdlfss593b55g1341zmwjvs5-davinci-resolve-beta-src.zip.drv
> curl: (3) URL using bad/illegal format or missing URL
> ```

I get that same error. I added some  debug to bring out RESOLVEURL and got
```shell
RESOLVEURL = Error: The download id '12e3370b90704a3eb632574b67f51425' was not found: lang=en
```
I just noticed that the version for the beta is "17.0b10". So I am now thinking that is the beta that was released *before* 17.1 -- and that it is no longer available for download. So, for anyone who was thinking of giving it a try because they wanted to see if the bleeding edge stuff works better -- don't bother. The 'beta' is older than 17.4.6.
