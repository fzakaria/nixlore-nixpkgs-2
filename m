From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: 0.10.10 -> 0.11.9
Date: Tue, 12 Jan 2021 18:16:55 +0000
Message-ID: <109130.rc555978674@nixpkgs.nixlore.dev>
In-Reply-To: <109130.patch.0714396196a9@nixpkgs.nixlore.dev>
References: <109130@nixpkgs.nixlore.dev> <109130.patch.0714396196a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109130#discussion_r555978674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
> @@ -9,12 +9,12 @@
> [...]
> +  version = "0.11.9";
>    pname = "gita";
>  
>    src = fetchFromGitHub {
> -    sha256 = "0k7hicncbrqvhmpq1w3v1309bqij6izw31xs8xcb8is85dvi754h";
> -    rev = "v${version}";
> +    sha256 = "9+zuLAx9lMfltsBqjvsivJ5wPnStPfq11XgGMv/JDpY=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
