From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Sun, 03 Jan 2021 11:07:13 +0000
Message-ID: <107028.rc550991017@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r550991017
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    };
> +
> +    doCheck = false;
> +  };
> +
> +  python = pkgs.python3.buildEnv.override {
> +    extraLibs = [ dpath ];
> +  };

```suggestion
```

you should use python3Packages everywhere in the file.
