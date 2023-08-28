From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: 0.1.1 -> 1.0.0
Date: Mon, 28 Aug 2023 01:03:44 +0000
Message-ID: <251864.rc1306791870@nixpkgs.nixlore.dev>
In-Reply-To: <251864.patch.ce4510f7c57e@nixpkgs.nixlore.dev>
References: <251864@nixpkgs.nixlore.dev> <251864.patch.ce4510f7c57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251864#discussion_r1306791870
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rofi-systemd/default.nix b/pkgs/tools/system/rofi-systemd/default.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rofi-systemd";
> -  version = "0.1.1";
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "IvanMalison";

```suggestion
    owner = "colonelpanic8";
```
name change?
