From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass-jsonapi: init at 1.11.1
Date: Wed, 17 Feb 2021 05:35:47 +0000
Message-ID: <113273.rc577337361@nixpkgs.nixlore.dev>
In-Reply-To: <113273.rc577212771@nixpkgs.nixlore.dev>
References: <113273@nixpkgs.nixlore.dev> <113273.rc577212771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113273#discussion_r577337361
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorSha256 = "0d4fyppsdfzvmjb0qvpnfnw0vl6z256bly7hfb0whk6rldks60wr";
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +
> +  doCheck = false;

is not necessary. Good catch
