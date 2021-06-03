From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Thu, 03 Jun 2021 15:55:00 +0000
Message-ID: <124435.rc644917342@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r644917342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with lib; {
> +    description = "A Matrix homeserver written in Rust";
> +    homepage = "https://conduit.rs/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pstn piegames ];
> +  };
> +}
> +

One final new line to much.
