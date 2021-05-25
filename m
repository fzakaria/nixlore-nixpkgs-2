From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:01:33 +0000
Message-ID: <124435.rc639264143@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639264143
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/conduit/default.nix b/pkgs/servers/conduit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +  cargoSha256 = "sha256-lhoJNOWxwQ8LuRgv8clYWwyn/RS8mOGvfGp3yuvSj7I=";
> +
> +  meta = with lib; {
> +    description = "A Matrix homeserver written in Rust";
> +    homepage = "https://conduit.rs/";
> +    license = licenses.asl20;
> +    maintainers = maintainers.pstn;

You can add me as maintainer (for the module as well)
