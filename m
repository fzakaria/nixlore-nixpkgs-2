From: "Jeffrey-Dozva" <Jeffrey-Dozva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Wed, 26 Jul 2023 13:07:29 +0000
Message-ID: <240509.c1651771054@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1651771054
X-GitHub-Login: Jeffrey-Dozva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carosy24 

─────────────────────────────────── Running ────────────────────────────────────

Usage: skims scan [OPTIONS] CONFIG_PATH
Try 'skims scan --help' for help.

Error: Invalid value for 'CONFIG_PATH': File './config.yaml' does not exist.

────────────────────────── 🗿 Failed with exit code 2 ──────────────────────────

command I am running:
`docker run -v /Users/jeffreydozva/Documents/developement/fitlov/FluidAttack/repo:/working-dir ghcr.io/fluidattacks/makes/arm64 m gitlab:fluidattacks/universe@trunk /skims scan ./config.yaml`

my folder structure:
CASA
ㄴ dockerfile
ㄴ repo
 . . ㄴconfig.yaml
   
the config.yaml is inside the repo
I am running the command inside the repo folder but still get the error using :
OS: Mac OS
Processor type: arm ( M1 pro)
