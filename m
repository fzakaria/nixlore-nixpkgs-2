From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sat, 31 Oct 2020 20:06:18 +0000
Message-ID: <102235.rc515534114@nixpkgs.nixlore.dev>
In-Reply-To: <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515534114
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
> @@ -10,61 +10,55 @@
> [...]
>      EOF
>    '';
> 
> +
> +  preBuild = ''
> +    make l10n_compile
> +  '';
> +

```suggestion
```
