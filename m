From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jurigged: init at 0.4.1
Date: Thu, 27 Jan 2022 12:13:55 +0000
Message-ID: <156598.rc793546135@nixpkgs.nixlore.dev>
In-Reply-To: <156598.patch.0a7be917809c@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev> <156598.patch.0a7be917809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598#discussion_r793546135
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jurigged/default.nix b/pkgs/development/python-modules/jurigged/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    codefind
> +    ovld
> +    watchdog
> +    giving
> +    rich
> +    hrepr
> +  ];
> +

```suggestion
  ];

  pythonImportsCheck = [
    "jurigged"
  ];
```
