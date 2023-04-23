From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] schemes: init at 0.2.0
Date: Sun, 23 Apr 2023 02:16:51 +0000
Message-ID: <227706.rc1174493786@nixpkgs.nixlore.dev>
In-Reply-To: <227706.patch.2a06edce7877@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev> <227706.patch.2a06edce7877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706#discussion_r1174493786
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "chergert";
> +    repo = "schemes";
> +    rev = version;
> +    sha256 = "sha256-XUC24KzZSU4+F2JZMsydukvAwEGdMxCnkPG6QHnCw6w=";

```suggestion
    hash = "sha256-XUC24KzZSU4+F2JZMsydukvAwEGdMxCnkPG6QHnCw6w=";
```
