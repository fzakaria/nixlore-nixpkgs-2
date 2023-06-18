From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Sun, 18 Jun 2023 16:28:07 +0000
Message-ID: <236850.rc1233335034@nixpkgs.nixlore.dev>
In-Reply-To: <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev> <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#discussion_r1233335034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.";
> +    homepage = "https://github.com/git-ecosystem/git-credential-manager";
> +    license = with licenses; [ mit ];
> +    platforms = with platforms; [ linux darwin ];

I think that is the default but I am not fully sure https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L89-L92
