From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teams: Adds Darwin
Date: Thu, 27 Jan 2022 16:44:36 +0000
Message-ID: <157006.rc793801521@nixpkgs.nixlore.dev>
In-Reply-To: <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev> <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006#discussion_r793801521
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -14,109 +14,150 @@
> [...]
> -    url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
> -    sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
> +  meta = with lib; {
> +    description = "Microsoft Teams";
> +    homepage = "https://teams.microsoft.com";
> +    downloadPage = "https://teams.microsoft.com/downloads";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.liff ];

Can you add yourself as a maintainer?
