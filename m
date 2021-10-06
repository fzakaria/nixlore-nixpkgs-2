From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-diff-patch: init at 1.4.0
Date: Wed, 06 Oct 2021 03:51:36 +0000
Message-ID: <140687.rc722864589@nixpkgs.nixlore.dev>
In-Reply-To: <140687.patch.e6ee9046786a@nixpkgs.nixlore.dev>
References: <140687@nixpkgs.nixlore.dev> <140687.patch.e6ee9046786a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140687#discussion_r722864589
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jd-diff-patch/default.nix b/pkgs/development/tools/jd-diff-patch/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  excludedPackages = [ "gae" "pack" ];
> +
> +  vendorSha256 = "sha256-w3mFra7Je+8qIDQMSyUYucoLZ6GtrZmr56O6xmihIYc=";
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "jd is a commandline utility and Go library for diffing and patching JSON values";

```suggestion
    description = "Commandline utility and Go library for diffing and patching JSON values";
```
Descriptions shouldn't start with the package name, and always with a uppercase letter, as by CONTRIBUTING.md:

>  * Be capitalized.
>  * Not start with the package name.
>  * Not have a period at the end.
