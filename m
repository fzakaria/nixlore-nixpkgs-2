From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyro-ppl: remove due to prolonged breakage
Date: Sat, 15 Aug 2020 17:26:23 +0000
Message-ID: <95350.rc471016489@nixpkgs.nixlore.dev>
In-Reply-To: <95350.patch.a0de804fdb1a@nixpkgs.nixlore.dev>
References: <95350@nixpkgs.nixlore.dev> <95350.patch.a0de804fdb1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95350#discussion_r471016489
X-GitHub-Login: bhipple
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

This thing looks extremely actively maintained (last commit 1 hour ago).  @stites @drewrisinger either of you used it?  Maybe it was just broken due to an old pytorch, and now just needs an uprev.
