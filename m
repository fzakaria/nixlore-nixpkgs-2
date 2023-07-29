From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpic: init at 1.0.0
Date: Sat, 29 Jul 2023 12:45:21 +0000
Message-ID: <246023.rc1278293623@nixpkgs.nixlore.dev>
In-Reply-To: <246023.rc1278289831@nixpkgs.nixlore.dev>
References: <246023@nixpkgs.nixlore.dev> <246023.rc1278289831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246023#discussion_r1278293623
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/acpic/default.nix b/pkgs/applications/misc/acpic/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "acpic";
> +  version = "1.0.0";
> +

done
