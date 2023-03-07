From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 01:30:07 +0000
Message-ID: <219906.rc1127248131@nixpkgs.nixlore.dev>
In-Reply-To: <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127248131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,82 @@
> [...]
> +            {
> +              WOODPECKER_AGENT_SECRET = "your-shared-secret-goes-here";
> +              WOODPECKER_HOST = "https://woodpecker.example.tld";
> +              WOODPECKER_OPEN = "true";
> +              WOODPECKER_GITEA = "true";
> +              WOODPECKER_GITEA_CLIENT = "ffffffff-ffff-ffff-ffff-ffffffffffff";
> +              WOODPECKER_GITEA_SECRET = "gto_**************************************";
> +              WOODPECKER_GITEA_URL = "https://git.example.tld";

```suggestion
              WOODPECKER_GITEA_URL = "https://git.example.com";
```
