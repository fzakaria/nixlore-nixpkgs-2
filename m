From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:44:16 +0000
Message-ID: <143852.rc739805588@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.de97acd19010@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.de97acd19010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739805588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/fetch.sh b/pkgs/development/libraries/qt-5/5.15/fetch.sh
> @@ -1,2 +1,59 @@
> [...]
> +    qtxmlpatterns \
> +    )
> +
> +srcs="$(dirname "${BASH_SOURCE[0]}")/srcs"
> +mkdir -p "$srcs"
> +
> +for module in "${module_list[@]}"
> +do

```suggestion
for module in "${module_list[@]}"; do
```
