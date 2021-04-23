From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: init at 1.10.2
Date: Fri, 23 Apr 2021 04:28:06 +0000
Message-ID: <120291.rc618929843@nixpkgs.nixlore.dev>
In-Reply-To: <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
References: <120291@nixpkgs.nixlore.dev> <120291.patch.9b6850eeb5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120291#discussion_r618929843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.beekeeperstudio.io/";
> +    description = "Open Source SQL Editor and Database Manager";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ Mdsp9070 ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add Mdsp9070``.
