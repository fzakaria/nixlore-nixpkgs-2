From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Mon, 24 Apr 2023 05:57:27 +0000
Message-ID: <214950.c1519423574@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1519423574
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, that is amazing, thank you! I still have to yet try it, I had no time the last week.
> 
> Is there any chance this can be upstreamed so we can just go `nix-shell -p sirikali` or something on a nix install out of the box? How would one go about that?

I don't think so, and unmount option doesn't work, and i don't know why honestly :(
and you can do  (callPackage ./sirikali.nix {}) in your home.nix or configuration.nix to install this as temporarily solution.
