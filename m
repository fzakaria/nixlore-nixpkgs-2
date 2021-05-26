From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/mkDerivation: derive pname and version when not given
Date: Wed, 26 May 2021 18:17:41 +0000
Message-ID: <124520.c849012159@nixpkgs.nixlore.dev>
In-Reply-To: <124520@nixpkgs.nixlore.dev>
References: <124520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124520#issuecomment-849012159
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds problematic for the same reason as [#68620 (comment)](https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-551021685).

Yeah, I was thinking about adding a check to ensure that `name = "${pname}-${version}`
