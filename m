From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: init at 0.14.0
Date: Fri, 17 Jun 2022 20:33:43 +0000
Message-ID: <133224.rc900486177@nixpkgs.nixlore.dev>
In-Reply-To: <133224.patch.9cf7759f9100@nixpkgs.nixlore.dev>
References: <133224@nixpkgs.nixlore.dev> <133224.patch.9cf7759f9100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133224#discussion_r900486177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sherlock-project";
> +    repo = pname;
> +    rev = "f8566960d461783558b7bcba5c818d9275de492a";
> +    sha256 = "sha256-6jG/SmsiEL63EcBrx2fcQDYbmMCA+A7Jsc3E4f5NGts=";
> +  };
> +
> +  nativeBuildInputs = [ pyenv makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
