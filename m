From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvehound: init at 1.0.4
Date: Thu, 23 Sep 2021 12:23:14 +0000
Message-ID: <139147.rc714740696@nixpkgs.nixlore.dev>
In-Reply-To: <139147.patch.fb1081ffa79c@nixpkgs.nixlore.dev>
References: <139147@nixpkgs.nixlore.dev> <139147.patch.fb1081ffa79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139147#discussion_r714740696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cvehound/default.nix b/pkgs/development/tools/analysis/cvehound/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    GitPython
> +    pytest
> +  ];
> +
> +  meta = with lib; {
> +    description = ''
> +      A tool to check linux kernel source dump for known CVEs
> +    '';

```suggestion
    description = "tool to check linux kernel source dump for known CVEs";
```
