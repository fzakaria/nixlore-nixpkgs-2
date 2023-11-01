From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn-cli: init at 0.2.4
Date: Wed, 01 Nov 2023 13:11:59 +0000
Message-ID: <246312.rc1378786070@nixpkgs.nixlore.dev>
In-Reply-To: <246312.patch.9dc80d6a32b9@nixpkgs.nixlore.dev>
References: <246312@nixpkgs.nixlore.dev> <246312.patch.9dc80d6a32b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246312#discussion_r1378786070
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sn-cli/default.nix b/pkgs/applications/misc/sn-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # requires a server instance to work against
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A command line interface for standard notes";
> +    homepage = "https://github.com/jonhadfield/sn-cli";
> +    license = licenses.agpl3;

Should be either agpl3Plus or agpl3Only, but upstream doesn't really specify
