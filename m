From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 09:49:51 +0000
Message-ID: <113731.c783245541@nixpkgs.nixlore.dev>
In-Reply-To: <113731@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#issuecomment-783245541
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > NOTE: I'm not sure if adding libsecret directly to buildinputs is a good idea, but it was the way I managed to compile and use the package.
> > 
> > 
> > Why should it be a bad idea?
> 
> Is more a question than an affirmative, we already have this line:
> 
> ```nix
>   qtWrapperArgs = [
>     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
>   ];
> ```
> 
> And I tried to mess with it to make ld find libsecret but didn't work, the first time I put it in buildInputs it worked.

I don't understand qt well, but maybe the `qtWrapperArgs` can be dropped now?
