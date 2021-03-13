From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fission: init at 1.12.0
Date: Sat, 13 Mar 2021 13:09:00 +0000
Message-ID: <116148.rc593749449@nixpkgs.nixlore.dev>
In-Reply-To: <116148.patch.1b0385825b3a@nixpkgs.nixlore.dev>
References: <116148@nixpkgs.nixlore.dev> <116148.patch.1b0385825b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116148#discussion_r593749449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fission/default.nix b/pkgs/development/tools/fission/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The cli used by end user to interact Fission";
> +    homepage = "https://fission.io";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ neverbehave ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

set by buildGoModule
