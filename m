From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 12:01:57 +0000
Message-ID: <246489.rc1280524428@nixpkgs.nixlore.dev>
In-Reply-To: <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280524428
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    openpyxl
> +    pandas
> +    pillow
> +    requests
> +    xmltodict
> +  ];
> +  all = api ++ console ++ database ++ graph ++ model ++ pipeline ++ similarity ++ workflow;
> +  optional-dependencies = {

```suggestion
  ];
  
  all = api ++ console ++ database ++ graph ++ model ++ pipeline ++ similarity ++ workflow;
  
  optional-dependencies = {
```
