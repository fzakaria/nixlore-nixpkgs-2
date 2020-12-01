From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Tue, 01 Dec 2020 00:15:53 +0000
Message-ID: <104761.rc532988284@nixpkgs.nixlore.dev>
In-Reply-To: <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev> <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r532988284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexid/default.nix b/pkgs/development/python-modules/lexid/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "lexid is a micro library to increment lexically ordered numerical ids";

```suggestion
    description = "micro library to increment lexically ordered numerical ids";
```
