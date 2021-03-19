From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 19 Mar 2021 23:48:54 +0000
Message-ID: <116570.rc598025240@nixpkgs.nixlore.dev>
In-Reply-To: <116570@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r598025240
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    python = "py3";
> +    sha256 = "0jagksgwfya0wa978yf24mdv4qrlklj7vld4qpi5a8n589jnrm9k";
> +  };
> +
> +  checkInputs = [ pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
to ensure that pytest is actually being ran.
