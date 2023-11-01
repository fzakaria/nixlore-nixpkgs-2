From: "micnem" <micnem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Wed, 01 Nov 2023 11:36:27 +0000
Message-ID: <240509.c1788810233@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1788810233
X-GitHub-Login: micnem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GlaciusTW @hanicab same here on MBP 2 GHz Quad-Core Intel Core i5.

I am running:

`docker run -v /Users/michaeln/Desktop/casaScan/mobile:/working-dir ghcr.io/fluidattacks/makes/amd64 m gitlab:fluidattacks/universe@trunk /skims scan ./config.yaml`

Tried with `config.yaml` inside and outside of repo to no avail...
