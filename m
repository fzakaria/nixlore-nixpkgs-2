From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Fri, 29 Apr 2022 17:44:12 +0000
Message-ID: <131254.c1113566771@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-1113566771
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn oh, I completely forgot about me posting this here as well :D

I'm still trying to wrap my head around the bootstrap for nix on darwin. I think this might be in the openssl stuff we import from whatever apple ships with, so unless they added headerpad_max_install_names we won't have enough space in there to begin with?

I think I might have to bisect the bootstrap and see which commit made it fail.
