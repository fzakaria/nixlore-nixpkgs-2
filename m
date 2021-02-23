From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Tue, 23 Feb 2021 21:06:29 +0000
Message-ID: <114054.rc581388430@nixpkgs.nixlore.dev>
In-Reply-To: <114054.patch.8578ba7cd407@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev> <114054.patch.8578ba7cd407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#discussion_r581388430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-xnU0GPQaxjMuAj1Uf1ir03hUNS2AY2W8fmbrlHUyAfk=";
> +  };
> +
> +  propagatedBuildInputs = [ certvalidator pyasn1 pyasn1-modules ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ralphje/signify";
> +    description = "a library that verifies PE Authenticode-signed binaries";

```suggestion
    description = "Library that verifies PE Authenticode-signed binaries";
```
