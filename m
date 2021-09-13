From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Mon, 13 Sep 2021 23:38:26 +0000
Message-ID: <137186.rc707791177@nixpkgs.nixlore.dev>
In-Reply-To: <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r707791177
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +      yarn --offline build:prod
> +    '';
> +
> +    distPhase = "true";
> +
> +    meta = with lib; {
> +      description = "🐀 Building a federated alternative to reddit in rust";

probably want to avoid unicode
```suggestion
      description = "Building a federated alternative to reddit in rust";
```
