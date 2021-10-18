From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orjail: init at 1.1
Date: Mon, 18 Oct 2021 15:30:34 +0000
Message-ID: <138293.rc731055396@nixpkgs.nixlore.dev>
In-Reply-To: <138293.patch.875fde78de09@nixpkgs.nixlore.dev>
References: <138293@nixpkgs.nixlore.dev> <138293.patch.875fde78de09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138293#discussion_r731055396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/orjail/default.nix b/pkgs/tools/security/orjail/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "06bwqb3l7syy4c1d8xynxwakmdxvm3qfm8r834nidsknvpdckd9z";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
