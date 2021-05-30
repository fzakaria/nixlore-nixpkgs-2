From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: version bump and allow overrides of unwrapped package
Date: Sun, 30 May 2021 10:01:50 +0000
Message-ID: <124906.rc642051618@nixpkgs.nixlore.dev>
In-Reply-To: <124906.rc642005439@nixpkgs.nixlore.dev>
References: <124906@nixpkgs.nixlore.dev> <124906.rc642005439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124906#discussion_r642051618
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  meta = {
> +    inherit homepage;
> +    description = "FPGA design and simulation software";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;
> +    hydraPlatforms = [ ]; # requireFile srcs cannot be fetched by hydra, ignore
> +    maintainers = with lib.maintainers; [ kwohlfahrt ];

Added.
