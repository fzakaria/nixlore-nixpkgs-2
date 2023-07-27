From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: 5.15 -> 5.16, update URLs and statically compile tools
Date: Thu, 27 Jul 2023 03:01:58 +0000
Message-ID: <244348.rc1275680751@nixpkgs.nixlore.dev>
In-Reply-To: <244348.patch.fdf983711819@nixpkgs.nixlore.dev>
References: <244348@nixpkgs.nixlore.dev> <244348.patch.fdf983711819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244348#discussion_r1275680751
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -33,7 +33,7 @@ mkYarnPackage rec {
>  
>    meta = {
>      description = "Web user interface for LXD.";
> -    homepage = "https://linuxcontainers.org/lxd/";
> +    homepage = "https://documentation.ubuntu.com/lxd/en/latest/";
>      changelog = "https://github.com/canonical/lxd-ui";

```suggestion
    homepage = "https://github.com/canonical/lxd-ui";
```
