From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Mon, 09 May 2022 09:42:35 +0000
Message-ID: <172032.c1120881111@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#issuecomment-1120881111
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar
> 
> Something like:
> 
> ```
> beets.override { 
>   pluginOverrides = { 
>     extrafiles = {
>       enable = true;
>       propagatedBuildInputs = [ beetsPackages.beets-extrafiles ];
>     };
>     convert.enable = false;
>   };
> }
> ```

This is nontrivial from just reading the code if may I say. Could you please document this? If not in official documentation, at least in a comment?
