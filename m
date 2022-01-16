From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orjail: init at 1.1
Date: Sun, 16 Jan 2022 20:24:22 +0000
Message-ID: <138293.rc785490271@nixpkgs.nixlore.dev>
In-Reply-To: <138293.patch.875fde78de09@nixpkgs.nixlore.dev>
References: <138293@nixpkgs.nixlore.dev> <138293.patch.875fde78de09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138293#discussion_r785490271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/orjail/default.nix b/pkgs/tools/security/orjail/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --replace '--hostname=host ' ""
> +  '';
> +
> +  meta = with lib; {
> +    description = "Force programs to exclusively use tor network";
> +    homepage = "https://gitlab.com/orjail/orjail";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ onny ];

```suggestion
    maintainers = with maintainers; [ onny ];
    platforms = platforms.linux;
```
