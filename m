From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Fri, 08 Apr 2022 14:27:57 +0000
Message-ID: <167785.c1092922278@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1092922278
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This can be worked-around by exporting `MOZ_DISABLE_CONTENT_SANDBOX=1`.
> 
> How secure/safe is it?

As far as I understand it disables all defense-in-dept (I think mozilla even considers it not a serious vulnerability to get code execution there). I think mozilla considers a sandbox escape the dangerous thing and this disables the sandbox. So this is probably really stupid. Reverting to a working commit is probably marginally better (maybe you can even cherry pick the Firefox update in top of it as that doesn't seem to the issue)
