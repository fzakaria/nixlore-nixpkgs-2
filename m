From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Sat, 20 Nov 2021 19:07:28 +0000
Message-ID: <146767.rc753704372@nixpkgs.nixlore.dev>
In-Reply-To: <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev> <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#discussion_r753704372
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "276ced7e9e3cb22e5d7c14748384a5cf5d9002257c0ed50c0e075b68011bb6d0";
> +  };
> +
> +  meta = with lib; {
> +    description = ''
> +      dbt (data build tool) is a command line tool that helps analysts and
> +      engineers transform data in their warehouse more effectively

It's a module and CLI tool.

```suggestion
    description = "Python module and CLI tool to transform data";
```

"Extensive" content should go to `longDescription`.
