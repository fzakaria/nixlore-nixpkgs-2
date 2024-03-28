From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Thu, 28 Mar 2024 00:05:18 +0000
Message-ID: <230394.rc1542167363@nixpkgs.nixlore.dev>
In-Reply-To: <230394@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1542167363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/rtg-tools/default.nix b/pkgs/applications/science/biology/rtg-tools/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "RealTimeGenomics";
> +    repo = "rtg-tools";
> +    rev = version;
> +    sha256 = "sha256-fMrrjrgaGxBVxn6qMq2g0oFv6qtfhZcQlkvv1E9Os6Y=";
> +  };
> +
> +  patches = [
> +    ./ant.patch

Please comment why we need this patch
