From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 18:36:54 +0000
Message-ID: <179808.c1172616718@nixpkgs.nixlore.dev>
In-Reply-To: <179808@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#issuecomment-1172616718
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I think it is happening is that Discord is trying to write something based on where it is installed...

I tried and got the same result. The good thing is that now I have an easier way to test it without messing up my working instance (adding `--set HOME /tmp --chdir /tmp`).
