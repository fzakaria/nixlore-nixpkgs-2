From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Thu, 23 Jun 2022 13:42:59 +0000
Message-ID: <178727.rc905039450@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905015933@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905015933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r905039450
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256:0dfvm62h6dwg18f17fn58nr09mfh6kylm8wy88j00fiy13l4wnb6";
> +  };
> +
> +  # Tools needed during build time
> +  nativeBuildInputs = [
> +    cmake
> +    # Makes the build faster, adds less than half a megabyte to the build
> +    # dependencies

I'd posit that specifying any build runner (e.g. GNU Make, Ninja) next to cmake is to be expected and does not warrant additional justification.
I'd only be interested to know why if something exotic happened, e.g. more than one was specified.
