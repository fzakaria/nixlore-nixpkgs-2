From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restish: init at 0.14.0
Date: Tue, 13 Sep 2022 17:45:49 +0000
Message-ID: <191094.rc969922146@nixpkgs.nixlore.dev>
In-Reply-To: <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev> <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094#discussion_r969922146
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    owner = "danielgtaylor";
> +    repo = pname;
> +    hash = "sha256-AzZwu9NjRRxBu4RCa8Pzi4yg6g1SIiE8V1VC2SqLiKk=";
> +  };
> +
> +  vendorHash = "sha256-NT928HSXWbxeyT4uunKKTjIsIAGTQtZUFh26WA/wH8Q=";
> +

```suggestion

  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
  
```
