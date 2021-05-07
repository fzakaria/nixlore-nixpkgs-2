From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add meta.mainProgram to dbeaver and jellyfin-media-player
Date: Fri, 07 May 2021 15:02:09 +0000
Message-ID: <122034.rc628280526@nixpkgs.nixlore.dev>
In-Reply-To: <122034.patch.efd381a7d8ab@nixpkgs.nixlore.dev>
References: <122034@nixpkgs.nixlore.dev> <122034.patch.efd381a7d8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122034#discussion_r628280526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -151,5 +151,6 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
>      maintainers = with maintainers; [ jojosch ];
> +    mainProgram = "dbeaver";

```suggestion
```

just change the pname to dbeaver to also match the directory name.
