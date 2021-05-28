From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/mkDerivation: derive pname and version when not given
Date: Fri, 28 May 2021 06:32:18 +0000
Message-ID: <124520.c850177937@nixpkgs.nixlore.dev>
In-Reply-To: <124520@nixpkgs.nixlore.dev>
References: <124520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124520#issuecomment-850177937
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually this is pretty cool!

> 
> Yeah, I was thinking about adding a check to ensure that `name = "${pname}-${version}`

we could also hunt down those occurrences (in nixpkgs), by adding a trace
