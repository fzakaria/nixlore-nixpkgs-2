From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:38:23 +0000
Message-ID: <173678.rc887812210@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.0d736172ed82@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.0d736172ed82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887812210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
> @@ -1,57 +1,67 @@
> [...]
>      inherit src version;
> -    pname = "gitsrht-shell";
> -    vendorSha256 = "sha256-aqUFICp0C2reqb2p6JCPAUIRsxzSv0t9BHoNWrTYfqk=";
> -  };
> +    pname = "gitsrht-api";
> +    modRoot = "api";
> +    vendorSha256 = "sha256-0YI20liP0X1McfiSUy29zJk2UqqAPBIfIfPLoJOE1uI=";
> +  } // import ./fix-gqlgen-trimpath.nix {inherit unzip;});

```suggestion
  } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
```
