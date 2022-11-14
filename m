From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.ExomeDepth 1.1.15 : error: expected ';' before 'extern' in mathcalls.h
Date: Mon, 14 Nov 2022 02:36:28 +0000
Message-ID: <187113.c1312959897@nixpkgs.nixlore.dev>
In-Reply-To: <187113@nixpkgs.nixlore.dev>
References: <187113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187113#issuecomment-1312959897
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed in ExomeDepth 1.1.16, which will be part of nixpkgs once we bump R to 4.2.2 (and pull in the latest CRAN). In the meantime you can override ExomeDepth and point it to the 1.1.16 source tarball.
