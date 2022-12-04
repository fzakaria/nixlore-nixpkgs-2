From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine-staging as input causes evaluation failure for cross-compile from 64bit host to 32bit target
Date: Sun, 04 Dec 2022 05:58:03 +0000
Message-ID: <204403.c1336328930@nixpkgs.nixlore.dev>
In-Reply-To: <204403@nixpkgs.nixlore.dev>
References: <204403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204403#issuecomment-1336328930
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting wine in `depsBuildBuild` instead of `nativeBuildInputs` seems to work. Is this correct?

In this case wine is being used for the `widl` tool https://www.winehq.org/docs/widl/ and I usually put tools used at build time in nativeBuildInputs.
