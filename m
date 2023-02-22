From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xc: init at 0.0.154
Date: Wed, 22 Feb 2023 13:43:11 +0000
Message-ID: <216638.rc1114344148@nixpkgs.nixlore.dev>
In-Reply-To: <216638.patch.83a04de6ac00@nixpkgs.nixlore.dev>
References: <216638@nixpkgs.nixlore.dev> <216638.patch.83a04de6ac00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216638#discussion_r1114344148
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  subPackages = [ "cmd/xc" ];
> +
> +  ldflags = [

Any specific reason to deviate from the defaults here?
