From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Sat, 13 Mar 2021 15:55:11 +0000
Message-ID: <116181.rc593767458@nixpkgs.nixlore.dev>
In-Reply-To: <116181.r611607558@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.r611607558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r593767458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/mastodon-archive/default.nix b/pkgs/applications/backup/mastodon-archive/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kensanata";
> +    repo = "mastodon-backup";
> +    rev = "v${version}";
> +    sha256 = "1dlrkygywxwm6xbn0pnfwd3f7641wnvxdyb5qihbsf62w1w08x8r";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ ];

```suggestion
```
