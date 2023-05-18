From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Thu, 18 May 2023 16:12:05 +0000
Message-ID: <232340.rc1198012946@nixpkgs.nixlore.dev>
In-Reply-To: <232340.patch.f730c41470d8@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev> <232340.patch.f730c41470d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#discussion_r1198012946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
> @@ -1,38 +1,21 @@
> [...]
> -    })
> -  ];
> +  src = fetchFromGitHub {
> +      owner = "pocoproject";
> +      repo = "poco";
> +      sha256 = "sha256-gQ97fkoTGI6yuMPjEsITfapH9FSQieR8rcrPR1nExxc=";
> +      rev = "poco-${version}-release";
> +    };

```suggestion
    owner = "pocoproject";
    repo = "poco";
    rev = "poco-${version}-release";
    hash = "sha256-gQ97fkoTGI6yuMPjEsITfapH9FSQieR8rcrPR1nExxc=";
  };
```
