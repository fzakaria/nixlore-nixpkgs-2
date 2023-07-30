From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Sun, 30 Jul 2023 15:26:41 +0000
Message-ID: <246203.rc1278582178@nixpkgs.nixlore.dev>
In-Reply-To: <246203.patch.45fac8552d98@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev> <246203.patch.45fac8552d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#discussion_r1278582178
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -50,12 +50,12 @@ in
> [...]
> +    version = "29.1";
>      variant = "mainline";
>      src = fetchFromSavannah {
>        repo = "emacs";
> -      rev = "29.1-rc1";
> -      hash = "sha256-p0lBSKsHrFwYTqO5UVIF/PgiqwdhYQE4oUVcPtd+gsU=";
> +      rev = "29.1";
> +      sha256 = "sha256-3HDCwtOKvkXwSULf3W7YgTz4GV8zvYnh2RrL28qzGKg=";

```suggestion
      hash = "sha256-3HDCwtOKvkXwSULf3W7YgTz4GV8zvYnh2RrL28qzGKg=";
```
