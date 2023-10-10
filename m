From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Tue, 10 Oct 2023 04:35:15 +0000
Message-ID: <257792.c1754354407@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1754354407
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Does ``torchWithRocm`` build properly on this PR?~
~It was missing ``setuptools`` for python3.11 in https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1752121616.~
~Is this a general issue with python-3.11 or specific to ``torchWithRocm``?~
~The reason I'm asking is IIRC this PR will change the default to 3.11.~
Found the issue, it was `nix-support` in `rocmtoolkit-joined`. Not this PR's problem.
