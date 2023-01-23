From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.mapAttrs': fix example
Date: Mon, 23 Jan 2023 16:26:24 +0000
Message-ID: <210995.c1400629787@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995#issuecomment-1400629787
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey guys just stumbled on that issue. I am the maintainer of noogle. @imincik: https://noogle.dev?search=mapAttrs' has (almost) the exact same information as the manual. https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.mapAttrs-prime Your information is already there:
> 
> > function signature
> > mapAttrs' :: (String -> Any -> { name = String; value = Any }) -> AttrSet -> AttrSet
> 
> The nixpkgs manual does not explicitly express that this big bold text is actually the function signature. That's the only difference here.
> 
> EDIT:
> 
> I do get however that you are confused with being new to that `nameValuePair` concept. Maybe we can improve noogle here and place link to used lib functions. (e.g. `nameValuePair` )

Thanks @hsjobeki . Just to make sure, I don't blame noogle for anything. It is a great new tool. Thank you very much for it.

If you guys think everything is OK, feel free to close this PR.
