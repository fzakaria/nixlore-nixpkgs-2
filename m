From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run toString on lists in env to allow lists in env
Date: Fri, 24 Feb 2023 05:04:50 +0000
Message-ID: <217962.c1442816039@nixpkgs.nixlore.dev>
In-Reply-To: <217962@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962#issuecomment-1442816039
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after digging in https://github.com/NixOS/nixpkgs/pull/72074 found https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609435309

>> env could be preprocessed and toString applied to lists of strings -@FRidh 

> I have purposefully avoided that, I'd prefer keeping env.* vars consistently scalar types. If necessary people can themselves build lists and toString it before passing it to the env attrs. They then should be aware that there is no special handling of arg splitting etc in env. -@globin
