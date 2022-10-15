From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Sat, 15 Oct 2022 21:03:42 +0000
Message-ID: <195551.rc996354619@nixpkgs.nixlore.dev>
In-Reply-To: <195551.patch.5f35f701b7bd@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.patch.5f35f701b7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996354619
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitsign/default.nix b/pkgs/tools/security/gitsign/default.nix
> @@ -1,19 +1,28 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-jL39U7kmdy5lo/caetpFlFCLfby6ftMWDMPq6yt3nUk=";
> +    sha256 = "sha256-hDVn7ZiZoY0FSgIsApZliMIq1xjuNdg+DMvKzP5kET0=";
>    };
> -  vendorSha256 = "sha256-9tmENlR3vVELmT7JWcz7RhtIji7go2V/Bsu9nMrvHfs=";
> +  vendorSha256 = "sha256-5hVcul5DlHZ0Gtw1LdBmxGpsmuD2bTtwPGysOUwe2k0=";
> +
> +  buildInputs = [ gitMinimal ];

You can remove this line, the build process do not depend on git.
