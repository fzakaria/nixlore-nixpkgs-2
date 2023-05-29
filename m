From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Mon, 29 May 2023 18:07:00 +0000
Message-ID: <215228.rc1209493627@nixpkgs.nixlore.dev>
In-Reply-To: <215228.rc1099568533@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.rc1099568533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1209493627
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orgparse/default.nix b/pkgs/development/python-modules/orgparse/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  nativeCheckInputs = [ pytest ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "";

The description that upstream uses is "Emacs org-mode parser in Python":

```suggestion
    description = "Emacs org-mode parser in Python";
```
