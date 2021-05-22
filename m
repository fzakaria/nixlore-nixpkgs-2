From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposurgeon: 3.44 -> 4.26
Date: Sat, 22 May 2021 23:56:53 +0000
Message-ID: <122854.rc637464570@nixpkgs.nixlore.dev>
In-Reply-To: <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
References: <122854@nixpkgs.nixlore.dev> <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122854#discussion_r637464570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/reposurgeon/default.nix b/pkgs/applications/version-management/reposurgeon/default.nix
> @@ -1,60 +1,40 @@
> [...]
> +    description = "A tool for editing version-control repository history";
> +    license = licenses.bsd3;
> +    homepage = "http://www.catb.org/esr/reposurgeon/";
> +    maintainers = with maintainers; [ dfoxfranke ];
> +    platforms = platforms.all;
> +  };
> +
>  }

```suggestion
  };
}
```
