From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: init at 3.6.2
Date: Wed, 31 Aug 2022 23:20:51 +0000
Message-ID: <187023.rc960098047@nixpkgs.nixlore.dev>
In-Reply-To: <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
References: <187023@nixpkgs.nixlore.dev> <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187023#discussion_r960098047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Graphical tool to analyze data, gathered from various hardware devices";
> +    homepage = "https://www.nongnu.org/dataexplorer/index.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ panicgh ];
> +    platforms = platforms.all;

```suggestion
    platforms = jdk.meta.platforms;
```
