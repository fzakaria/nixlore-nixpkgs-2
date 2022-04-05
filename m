From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 22:09:58 +0000
Message-ID: <167016.rc843302677@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843188529@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843188529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843302677
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -0,0 +1,112 @@
> [...]
> +    "10.2" = "8.3.2";
> +    "11.0" = "8.3.2";
> +    "11.1" = "8.3.2";
> +    "11.2" = "8.3.2";
> +    "11.3" = "8.3.2";
> +    "11.4" = "8.3.2";
> +    "11.5" = "8.3.2";
> +    "11.6" = "8.3.2";

Actually, I think I should undo that, and pin 11.5 instead
