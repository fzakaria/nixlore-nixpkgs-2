From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirstalk: init at 1.3.3
Date: Wed, 28 Sep 2022 22:23:00 +0000
Message-ID: <193308.rc982908816@nixpkgs.nixlore.dev>
In-Reply-To: <193308.patch.8c0453705721@nixpkgs.nixlore.dev>
References: <193308@nixpkgs.nixlore.dev> <193308.patch.8c0453705721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193308#discussion_r982908816
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dirstalk/default.nix b/pkgs/tools/security/dirstalk/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stefanoj3";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-gSMkTGzMDI+scG3FQ0u0liUDL4qOPPW2UWLlAQcmmaA=";
> +  };
> +
> +  vendorSha256 = "sha256-nesKIaMMuN71LpvX8nOm7hDecgGjnx3tmsinrJg4GpQ=";

```suggestion
  vendorHash = "sha256-nesKIaMMuN71LpvX8nOm7hDecgGjnx3tmsinrJg4GpQ=";
```
