From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Sat, 23 Oct 2021 16:23:27 +0000
Message-ID: <142236.c950176381@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-950176381
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there a case to be made for security?
> The same reason why nixpkgs prefers from source over pre-compiled binaries.  
> It's an additional attack surface where people could include code that's not in the actual code-base; since reproducibility of the resulting tarball cannot be confirmed over different distros (read: program versions) anyways. 
> 
I personally agree with this and you don't have to suspect malicious intent of the maintainers. Maybe they have a virus on their PC or accidentally used an old vulnerable version of some build tool. Or they didn't clone the latest revision of their project with a fix. Maybe their download server was vulnerable (well you could argue this could happen with gitlab etc too but then the commit hash wouldn't match and that's easier to detect as there need to be valid commits etc (signed in the best case).)

There are literally a million additional attack vectors and for autoconf software I don't this the additional effort here is that large.
