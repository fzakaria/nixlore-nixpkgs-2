From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 21:05:05 +0000
Message-ID: <141400.c942719783@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-942719783
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't comment at length atm but I may have been mentioned because the [`resholveScript` and `resholveScriptBin` functions](https://github.com/abathur/nixpkgs/blob/b5113a1508062c2718bc554dab7f6907ca68faed/pkgs/development/misc/resholve/default.nix#L20-L52), introduced in #139253 and #140099, have significant overlap with the goals here?
> 
> My only real "concerns" are about long-term clarity in this ~domain.
> 
> I'm not sure I have any prescriptions, but the overlap is probably worth discussing. IIRC @grahamc has been pining for something along these lines that combines resholve and shellcheck, and may have thoughts...

Oh, very interesting, I did not know about resholve. I can try modifying the approach here so that it uses resholve instead of meddling with the PATH?
