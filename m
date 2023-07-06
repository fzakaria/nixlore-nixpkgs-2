From: "aleeusgr" <aleeusgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Package ... is marked as insecure" messages could be more actionable
Date: Thu, 06 Jul 2023 07:16:22 +0000
Message-ID: <209804.c1623118803@nixpkgs.nixlore.dev>
In-Reply-To: <209804@nixpkgs.nixlore.dev>
References: <209804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209804#issuecomment-1623118803
X-GitHub-Login: aleeusgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Describe the bug
> 1. I update.
> 2. I get a message about python2 being unsupported.
> 
> I thumbs up my terminal because I can't really do anything with this information. I have no idea what the dependency chain is that leads to python 2 being included in my toplevel derivation.
> 
> Furthermore, the attribute name, the path to the derivation source and more is printed, but never the derivation store path which would allow me to investigate further with `nix why-depends`.
> 
> But, I am fairly used to breaking out `nix eval --raw --derivation #foo.drvPath` and then firing that into `nix-store --query --graph ...` and then grepping through that, but it feels there should be a better way.

Hi!
So I am facing python2 issue on my daily machine, may you expand and point to a doc?
How do I research it? 
Do I understand right that a package in my nixos-config has python2 in the dependency tree and I need to find which one?

Thank you
