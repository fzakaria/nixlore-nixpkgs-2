From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meteor: Missing shared libraries: libcurl.so.4 & liblzma.so.5
Date: Fri, 28 Apr 2023 16:48:23 +0000
Message-ID: <216969.c1527824719@nixpkgs.nixlore.dev>
In-Reply-To: <216969@nixpkgs.nixlore.dev>
References: <216969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216969#issuecomment-1527824719
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding curl and lzma to
> 
> https://github.com/NixOS/nixpkgs/blob/d2c3bf424abb78f3879f5a9f9983e85f1bbaa4aa/pkgs/servers/meteor/default.nix#L82
> may fix it

Thanks for the tip! I've tried it, but it doesn't seem to help - until I figured I also need to add it to the patching script's library path - now it works :tada: 

**PR: https://github.com/NixOS/nixpkgs/pull/228755**
