From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Sat, 30 Apr 2022 11:32:49 +0000
Message-ID: <170887.c1113972220@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1113972220
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I believe toPythonApplication should strip python from the propagated inputs

That's on purpose not done to avoid a rebuild.
