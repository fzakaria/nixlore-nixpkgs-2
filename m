From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Sun, 29 Nov 2020 05:07:18 +0000
Message-ID: <94561.rc532156551@nixpkgs.nixlore.dev>
In-Reply-To: <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev> <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#discussion_r532156551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    "main.version=${version}"
> +  ];
> +  meta = {
> +    description = "Shipyard is a tool for building modern cloud native development environments";
> +    homepage = "https://shipyard.run";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ cpcloud ];
> +    platforms = lib.platforms.unix;

```suggestion
```
That is not required.
