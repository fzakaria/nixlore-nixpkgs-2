From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-cli: init at 1.19.0
Date: Mon, 01 Aug 2022 14:14:47 +0000
Message-ID: <180844.rc934581921@nixpkgs.nixlore.dev>
In-Reply-To: <180844.rc934474365@nixpkgs.nixlore.dev>
References: <180844@nixpkgs.nixlore.dev> <180844.rc934474365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180844#discussion_r934581921
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "sha256-2zF/cBc6TjAcFAI3zJ0yBQrVWDK5nkxYYkb04bjSjgY=";
> +  };
> +
> +  vendorSha256 = "sha256-1UFahXol1Lceccr/f24Mbhtk8bWyh4+Mb5VYZvF6VWs=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # reduce binary size

Removed
