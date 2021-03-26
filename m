From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isso: 0.12.4 -> 0.12.5
Date: Fri, 26 Mar 2021 17:44:17 +0000
Message-ID: <117582.c808405066@nixpkgs.nixlore.dev>
In-Reply-To: <117582@nixpkgs.nixlore.dev>
References: <117582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117582#issuecomment-808405066
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda right, buildInputs is the wrong place, it should be in _native_BuildInputs (setup_requires). Fixed.
