From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonImportsCheck` doesn't work with nonstandard `installPhase`
Date: Sat, 04 Jun 2022 20:03:04 +0000
Message-ID: <175227.c1146677605@nixpkgs.nixlore.dev>
In-Reply-To: <175227@nixpkgs.nixlore.dev>
References: <175227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175227#issuecomment-1146677605
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to export `PYTHONPATH_BUILD`, `PYTHONPATH_CHECK` and `PYTHONPATH_INSTALL` and then set `PYTHONPATH` to the variable for the specific phase.
