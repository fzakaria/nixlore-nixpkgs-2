From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Thu, 17 Nov 2022 00:54:02 +0000
Message-ID: <193783.rc1024650890@nixpkgs.nixlore.dev>
In-Reply-To: <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r1024650890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  # arangodb is compiled only for particular target architectures
> +  # (i.e. "haswell"). Thus, these tests may not pass reproducibly,
> +  # failing with: `166: Illegal instruction` if not run on arangodb's
> +  # specified architecture.
> +  #
> +  # nonetheless, the client library should remain in nixpkgs - since
> +  # the client library will talk to arangodb across the network and
> +  # architecture issues will be irrelevant.

```suggestion
```
