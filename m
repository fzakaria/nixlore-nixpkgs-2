From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: init at 2021-03-06
Date: Sat, 27 Mar 2021 00:05:00 +0000
Message-ID: <117737.rc602637933@nixpkgs.nixlore.dev>
In-Reply-To: <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
References: <117737@nixpkgs.nixlore.dev> <117737.patch.af57dd5747e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117737#discussion_r602637933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gamerbackup/default.nix b/pkgs/tools/backup/gamerbackup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2021-03-06";
> +  rev = "5a94e60148628fc7796d15c53d0ed87184322053";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "leijurv";
> +    repo = "gb";
> +    sha256 = "07skhwnxvm6yngb2665gkh5qbiyp7hb7av8dkckzypmd4k8z93cm";

```suggestion
    owner = "leijurv";
    repo = "gb";
    rev = "5a94e60148628fc7796d15c53d0ed87184322053";
    sha256 = "07skhwnxvm6yngb2665gkh5qbiyp7hb7av8dkckzypmd4k8z93cm";
```
