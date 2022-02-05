From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot utilities not usable from Nix store; must be installed in /etc
Date: Sat, 05 Feb 2022 16:44:43 +0000
Message-ID: <158182.c1030656869@nixpkgs.nixlore.dev>
In-Reply-To: <158182@nixpkgs.nixlore.dev>
References: <158182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158182#issuecomment-1030656869
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd need to take a look at the code and maybe ask upstream, but what solution do you propose?
How would `withPackages` work for something like this? Would we need to patch dovecot to read plugin paths from environment variabes? I'm not sure that's better than the status quo, tbh.
