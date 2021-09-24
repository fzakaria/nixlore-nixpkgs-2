From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioapns: init 2.0.2
Date: Fri, 24 Sep 2021 14:38:26 +0000
Message-ID: <139322.rc715669890@nixpkgs.nixlore.dev>
In-Reply-To: <139322.patch.868a8a521854@nixpkgs.nixlore.dev>
References: <139322@nixpkgs.nixlore.dev> <139322.patch.868a8a521854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139322#discussion_r715669890
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioapns/default.nix b/pkgs/development/python-modules/aioapns/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    h2
> +    pyopenssl
> +    pyjwt
> +  ];
> +

As there are no tests.

```suggestion
  # Project has no tests
  doCheck = false;
```
