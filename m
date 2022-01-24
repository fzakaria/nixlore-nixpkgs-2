From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Mon, 24 Jan 2022 01:37:50 +0000
Message-ID: <146267.rc790366525@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc753706845@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc753706845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r790366525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/default.nix b/pkgs/development/python-modules/online-judge-tools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0zkzmmjgjb6lyrzq1ip54cpnp7al9a7mcyjyi5vx58bvnx3q0c6m";
> +  };
> +
> +  propagatedBuildInputs = [ colorama online-judge-api-client requests ];
> +
> +  # Requires internet access
> +  doCheck = false;

```suggestion
  doCheck = false;

  pythonImportsCheck = [ "onlinejudge_command" ];
```
