From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen-compose: 0.16.5 -> 0.17.1
Date: Tue, 28 Feb 2023 19:34:52 +0000
Message-ID: <218822.c1448748978@nixpkgs.nixlore.dev>
In-Reply-To: <218822@nixpkgs.nixlore.dev>
References: <218822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218822#issuecomment-1448748978
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ mutagen-compose --help
> panic: executable built with without correct tag
> 
> goroutine 1 [running]:
> main.init.2()
> 	github.com/mutagen-io/mutagen-compose/cmd/mutagen-compose/tagcheck.go:6 +0x2c
> ```

They changed part of their license, wonderful.  Do we want to stick with the free license or enable the SSPL specific code?
