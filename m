From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.1.22 -> 6.1.26
Date: Mon, 02 Aug 2021 08:48:31 +0000
Message-ID: <132223.rc680789137@nixpkgs.nixlore.dev>
In-Reply-To: <132223.patch.dd162b06118a@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev> <132223.patch.dd162b06118a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223#discussion_r680789137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,6 +104,10 @@ in stdenv.mkDerivation {
>      })
>    ++ [
>      ./qtx11extras.patch
> +  ] ++ [

```suggestion
```
