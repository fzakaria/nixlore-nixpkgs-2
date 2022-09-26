From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Mon, 26 Sep 2022 15:56:20 +0000
Message-ID: <192118.rc980232918@nixpkgs.nixlore.dev>
In-Reply-To: <192118.patch.00b57fb2c097@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev> <192118.patch.00b57fb2c097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#discussion_r980232918
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Dummerle";
>      repo = "Rare";
>      rev = version;
> -    sha256 = "sha256-2l8Id+bA5Ugb8+3ioiZ78dUtDusU8cvZEAMhmYBcJFc=";
> +    sha256 = "sha256-UN7WJM2r45iyqnn7iV2CmPZUfb1ulzkJhjkIbstwTe4=";
>      fetchSubmodules = true;

```suggestion
```
As `legendary-gl` is now being built as a Python dependency instead of a submodule, you can now remove this
