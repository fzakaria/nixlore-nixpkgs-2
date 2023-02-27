From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Mon, 27 Feb 2023 23:27:35 +0000
Message-ID: <216037.rc1119419486@nixpkgs.nixlore.dev>
In-Reply-To: <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1119419486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/update.sh b/pkgs/servers/jellyseerr/update.sh
> @@ -0,0 +1,41 @@
> [...]
> +  echo "Usage: $0 [git release tag]"
> +  exit 1
> +fi
> +
> +tag="$1"
> +
> +set -euo pipefail
> +

```suggestion
```
