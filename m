From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] battop: init a version 0.2.4
Date: Sun, 08 Aug 2021 04:04:31 +0000
Message-ID: <133012.rc684710780@nixpkgs.nixlore.dev>
In-Reply-To: <133012.patch.bc59236cb1a6@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev> <133012.patch.bc59236cb1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012#discussion_r684710780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/battop/default.nix b/pkgs/tools/system/battop/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      battop is an interactive viewer, similar to top,
> +      htop and other *top utilities, but about
> +      the batteries installed in your notebook.'';
> +    homepage = "https://github.com/svartalf/rust-battop";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hdhog ];
> +    platforms = platforms.unix;
> +    mainProgram = "battop";

```suggestion
```
both are defaults.
