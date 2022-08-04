From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwdiff: init at 2.1.4
Date: Thu, 04 Aug 2022 11:43:10 +0000
Message-ID: <185098.rc937682417@nixpkgs.nixlore.dev>
In-Reply-To: <185098.patch.c4447eee1cf0@nixpkgs.nixlore.dev>
References: <185098@nixpkgs.nixlore.dev> <185098.patch.c4447eee1cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185098#discussion_r937682417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwdiff/default.nix b/pkgs/applications/misc/dwdiff/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [
> +    gettext
> +    icu
> +  ];
> +
> +  meta = with lib; {
> +    description = "A front-end for the diff program that operates at the word level instead of the line level";

```suggestion
    description = "Front-end for the diff program that operates at the word level instead of the line level";
```
