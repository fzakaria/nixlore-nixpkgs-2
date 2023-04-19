From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve makeWrapper's wrapped program naming
Date: Wed, 19 Apr 2023 20:28:20 +0000
Message-ID: <144981.c1515337321@nixpkgs.nixlore.dev>
In-Reply-To: <144981@nixpkgs.nixlore.dev>
References: <144981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144981#issuecomment-1515337321
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we have binary wrappers now
> 
> And they fixed the problem? How? (Or should this issue just re-target _binary_ wrappers?)

binary wrappers are able to pass on ARGV0 better and wrapProgram passes --inherit-argv0 to makeWrapper
