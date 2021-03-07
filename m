From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sun, 07 Mar 2021 09:53:10 +0000
Message-ID: <115270.rc589003988@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc588908547@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc588908547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r589003988
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/artoh/kitupiikki";
> +    description = "An accounting tool suitable for Finnish assocications and small business";
> +    maintainers = [ "gspia" ];

Added gspia into maintainers in one commit and after it made the mainainers-line change in another commit.
