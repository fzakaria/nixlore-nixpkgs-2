From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Thu, 11 May 2023 10:59:17 +0000
Message-ID: <231065.rc1190997576@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1190243918@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1190243918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1190997576
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,248 @@
> [...]
> +        DyanmicUser = true;
> +      };
> +      environment = {
> +        FERRETDB_POSTGRESQL_URL = "postgresql://localhost:5432";
> +        FERRETDB_LOG_LEVEL = "debug";
> +        FERRETDB_TELEMETRY = "disable";
> +      };
> +    };

I created a ferretdb module here : https://github.com/NixOS/nixpkgs/pull/231138
Would be interested to have your feedback and know if it would fit your usecase
