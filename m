From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Sun, 23 Oct 2022 16:44:55 +0000
Message-ID: <190181.rc1002737862@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc998126878@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc998126878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r1002737862
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage.nix b/nixos/tests/garage.nix
> @@ -0,0 +1,168 @@
> [...]
> +      virtualisation.diskSize = 2 * 1024;
> +    };
> +
> +
> +in {
> +  name = "garage";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ raitobezarius ];

Addressed.
