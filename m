From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Fri, 29 Jul 2022 16:32:57 +0000
Message-ID: <183717.rc933441369@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.5c2783bccba5@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.5c2783bccba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933441369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mysql/default.nix b/pkgs/os-specific/linux/pam_mysql/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "07acf0hbhkd0kg49gnj4nb5ilnv3v4xx3dsggvzvjg8gi3cjmsap";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja ];
> +  buildInputs = [ pam libmysqlclient mariadb ];
> +
> +  meta = with lib; {
> +    description = "A PAM authentication module against a MySQL database";

```suggestion
    description = "PAM authentication module against a MySQL database";
```
