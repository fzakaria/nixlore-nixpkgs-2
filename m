From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.5.3 -> 1.5.5
Date: Fri, 06 Oct 2023 10:36:18 +0000
Message-ID: <258809.rc1348552095@nixpkgs.nixlore.dev>
In-Reply-To: <258809.patch.86d6401d3e21@nixpkgs.nixlore.dev>
References: <258809@nixpkgs.nixlore.dev> <258809.patch.86d6401d3e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258809#discussion_r1348552095
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -17,7 +17,7 @@ buildNpmPackage rec {
>      owner = "Vendicated";
>      repo = "Vencord";
>      rev = "v${version}";
> -    sha256 = "sha256-yRbFXjPJq0Ui7JW6YhlfnDf+YWyO5qzJTntEyFLVcVY=";
> +    sha256 = "sha256-W4pu2ivOxqp0KpXjnYQmFyz+nwRptegHlTra2IsRFQ8=";

(non-blocking)
```suggestion
    hash = "sha256-W4pu2ivOxqp0KpXjnYQmFyz+nwRptegHlTra2IsRFQ8=";
```
