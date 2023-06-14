From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] refmt: init at 1.16.0
Date: Wed, 14 Jun 2023 20:27:08 +0000
Message-ID: <236054.rc1230129295@nixpkgs.nixlore.dev>
In-Reply-To: <236054.rc1229923462@nixpkgs.nixlore.dev>
References: <236054@nixpkgs.nixlore.dev> <236054.rc1229923462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236054#discussion_r1230129295
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/refmt/default.nix b/pkgs/development/tools/refmt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-MiYUDEF9W0VAiOX6uE8doXtGAekIrA1cfA8A2a7xd2I=";
> +
> +  meta = with lib; {
> +    description = "Reformat HCL <-> JSON <-> YAML";
> +    homepage = "https://github.com/rjeczalik/refmt";
> +    license = licenses.agpl3;

Done!
