From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvehound: init at 1.0.4
Date: Thu, 23 Sep 2021 12:23:35 +0000
Message-ID: <139147.rc714740937@nixpkgs.nixlore.dev>
In-Reply-To: <139147.patch.fb1081ffa79c@nixpkgs.nixlore.dev>
References: <139147@nixpkgs.nixlore.dev> <139147.patch.fb1081ffa79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139147#discussion_r714740937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cvehound/default.nix b/pkgs/development/tools/analysis/cvehound/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    description = ''
> +      A tool to check linux kernel source dump for known CVEs
> +    '';
> +    homepage = "https://github.com/evdenis/cvehound";
> +    # See https://github.com/evdenis/cvehound/issues/22
> +    license = with licenses; [ gpl2Only gpl3Only ];
> +    platforms = platforms.unix;

```suggestion
```
That is the default for buildPythonApplication.
