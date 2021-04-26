From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Mon, 26 Apr 2021 15:04:48 +0000
Message-ID: <120619.rc620385380@nixpkgs.nixlore.dev>
In-Reply-To: <120619.patch.281efa265179@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.patch.281efa265179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r620385380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/semiphemeral/default.nix b/pkgs/tools/misc/semiphemeral/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  doCheck = false;  # upstream has no tests
> +
> +  pythonImportsCheck = [ "semiphemeral" ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [ click sqlalchemy flask tweepy colorama ];
> +

```suggestion

```
