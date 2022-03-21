From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Mon, 21 Mar 2022 21:20:09 +0000
Message-ID: <164248.rc831553039@nixpkgs.nixlore.dev>
In-Reply-To: <164248.patch.10d595efc191@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev> <164248.patch.10d595efc191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r831553039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
> @@ -1,13 +1,14 @@
> [...]
>    pname = "tpmmanager";
>  
> -  src = fetchgit {
> -    url = "https://github.com/Sirrix-AG/TPMManager";
> +  src = fetchFromGitHub {
> +    owner = "Rohde-Schwarz";
> +    repo = "TPMManager";
>      rev = "9f989206635a6d2c1342576c90fa73eb239519cd";

```suggestion
    rev = "v${version}";
```
