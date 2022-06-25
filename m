From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 18:37:31 +0000
Message-ID: <179019.rc906712368@nixpkgs.nixlore.dev>
In-Reply-To: <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev> <179019.patch.58f73da66884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#discussion_r906712368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "1.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "HaxeFoundation";
> +    repo = "hashlink";
> +    rev = version;
> +    sha256 = "AiUGhTxz4Pkrks4oE+SAuAQPMuC5T2B6jo3Jd3sNrkQ=";
> +  };

```suggestion
  };

  patches = [ ./hashlink.patch ];
```
