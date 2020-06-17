From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-swagger: init at 0.24.0
Date: Wed, 17 Jun 2020 17:23:50 +0000
Message-ID: <90682.rc441706833@nixpkgs.nixlore.dev>
In-Reply-To: <90682.patch.d6d8e7b6b9be@nixpkgs.nixlore.dev>
References: <90682@nixpkgs.nixlore.dev> <90682.patch.d6d8e7b6b9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90682#discussion_r441706833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-swagger/default.nix b/pkgs/development/tools/go-swagger/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "020z4izc8i4yhbbr8h2fn8bqbis9q9yfcrjnixd6rsiayw1brh4p";
> +
> +  subPackages = ["cmd/swagger"];
> +
> +  meta = with lib; {
> +    description = "Golang implementation of Swagger 2.0, representation of your RESTful API.";

CONTRIBUTING.md
```suggestion
    description = "Golang implementation of Swagger 2.0, representation of your RESTful API";
```
