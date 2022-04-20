From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metal-cli: 0.7.3 -> 0.7.4
Date: Wed, 20 Apr 2022 15:40:00 +0000
Message-ID: <169087.rc854287772@nixpkgs.nixlore.dev>
In-Reply-To: <169087.rc854179868@nixpkgs.nixlore.dev>
References: <169087@nixpkgs.nixlore.dev> <169087.rc854179868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169087#discussion_r854287772
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -2,22 +2,29 @@
> [...]
> +  subPackages = [ "cmd/metal" ];
> +
>    ldflags = [
>      "-X github.com/equinix/metal-cli/cmd.Version=${version}"
>    ];
>  
> -  vendorSha256 = "sha256-F8d5i9jvjY11Pv6w0ZXI3jr0Wix++B/w9oRTuJGpQfE=";
> +  # Tests aren't worth running (Few & irrelevant)

> Is it few/irrelevant because of subPackages?

Yes. Removed it.

> If it's few/irrelevant either way then please keep `doCheck = false;`

Done.
