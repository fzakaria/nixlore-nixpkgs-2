From: "frprm" <frprm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Thu, 27 Jul 2023 19:31:52 +0000
Message-ID: <244159.c1654416138@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1654416138
X-GitHub-Login: frprm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still broken for me on release-23.05, after a `nix flake update` (nixos.verison 23.05.20230727.9462344), even though it seems like this has been backported.
> 
> ```
> # docker compose up
> [+] Building 0.0s (0/0)
> http: invalid Host header
> ```
> 
> EDIT: Looks like it might be a docker vs docker compose issue, `docker run hello-world` works.

I observed the same. Docker compose exhibits the issue and Docker doesn’t…
