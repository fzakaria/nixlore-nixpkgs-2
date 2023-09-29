From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Fri, 29 Sep 2023 18:44:34 +0000
Message-ID: <258048.c1741338054@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1741338054
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @WolfangAukang: indigenous-desktop, binary provenance, package seems obsolete
> > 
> > 
> > Not obsolete, they changed the repo name. I can build it from source, but the problem is that it does not work with an Electron version superior to 19.
> 
> Then it should be marked `knownVulnerable`, because they use an end-of-life and vulnerable electron version. Please make that happen if you are opposed to removing it.

You mean `knownVulnerabilities`? Not able to find any examples with `knownVulnerable`.
