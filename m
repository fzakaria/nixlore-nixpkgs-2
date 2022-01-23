From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: init at 0.36.0
Date: Sun, 23 Jan 2022 02:45:54 +0000
Message-ID: <155016.rc790206978@nixpkgs.nixlore.dev>
In-Reply-To: <155016.patch.628bf32777c4@nixpkgs.nixlore.dev>
References: <155016@nixpkgs.nixlore.dev> <155016.patch.628bf32777c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155016#discussion_r790206978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # tests require a running docker instance
> +  doCheck = false;
> +
> +  postInstall = ''
> +    # avoid update checks when generating completions
> +    export SYFT_CHECK_FOR_APP_UPDATE=false
> +

I am not sure if we want to disable them all the time.
