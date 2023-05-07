From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Sun, 07 May 2023 15:05:48 +0000
Message-ID: <227053.rc1186869055@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1186869055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,424 @@
> [...]
> +    mimeTypes = [ "x-scheme-handler/zotero" "text/plain" ];
> +    terminal = false;
> +    actions = {
> +      profile-manager-window = {
> +        name = "Profile Manager";
> +        exec = "${pname} -P";
> +      };
> +    };

```suggestion
    actions.profile-manager-window = {
      name = "Profile Manager";
      exec = "${pname} -P";
    };
```
nit
