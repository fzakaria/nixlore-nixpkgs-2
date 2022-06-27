From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Mon, 27 Jun 2022 10:11:17 +0000
Message-ID: <170887.c1167159103@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1167159103
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what I had in mind is :
- for python applications, append "python" to path so that in a nix-shell, my selected python takes precedence (and the python application works regardless of the presence of a python in PATH)
- for python libraries, keep as is, aka prepend "python" to path 

but I suppose it wont avoid a rebuild so that's not a good idea anyway, let's forget about it xD
