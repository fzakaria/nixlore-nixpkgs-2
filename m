From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Sat, 21 Aug 2021 17:38:26 +0000
Message-ID: <134764.rc693381378@nixpkgs.nixlore.dev>
In-Reply-To: <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r693381378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      sha256 = "sha256-NAimivO3m4UUPM4JgLWGq2FbXOaXdQEL/DqZAcy+kEw=";
> +    };
> +    propagatedBuildInputs = oa.propagatedBuildInputs or [ ] ++ [
> +      pynacl
> +      docutils
> +      pycryptodome
> +      wheel
> +    ];

this probably should have been it's own package if it's being release separately from libagent
