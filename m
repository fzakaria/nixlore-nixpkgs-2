From: "carosy24" <carosy24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Tue, 25 Jul 2023 01:40:13 +0000
Message-ID: <240509.c1648838550@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1648838550
X-GitHub-Login: carosy24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @sakib00 

This may not be helpful, but here's a rewrite of what I did last week
I ran a command in the repo folder, and this is what I ran

docker run -v /Users/carosy/Downloads/CASA/repo:/working-dir ghcr.io/fluidattacks/makes/amd64 m gitlab:fluidattacks/universe@trunk /skims scan ./config.yaml
