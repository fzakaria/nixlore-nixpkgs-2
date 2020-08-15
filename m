From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyro-ppl: remove due to prolonged breakage
Date: Sat, 15 Aug 2020 17:59:37 +0000
Message-ID: <95350.rc471019157@nixpkgs.nixlore.dev>
In-Reply-To: <95350.rc471016489@nixpkgs.nixlore.dev>
References: <95350@nixpkgs.nixlore.dev> <95350.rc471016489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95350#discussion_r471019157
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -1,39 +0,0 @@
> [...]
> -  '';
> -
> -  meta = {
> -    description = "A Python library for probabilistic modeling and inference";
> -    homepage = "http://pyro.ai";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ teh ];
> -    broken = true;

could be that it has a very large and fragile dependency graph, in which case, it would be hard to maintain in context on the nixpkgs python set
