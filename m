From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 10:03:22 +0000
Message-ID: <118633.rc607714622@nixpkgs.nixlore.dev>
In-Reply-To: <118633.patch.0e31f097742d@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.patch.0e31f097742d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607714622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -87,6 +87,13 @@ with lib.maintainers; {
>      scope = "Maintain GNOME desktop environment and platform.";
>    };
>  
> +  home-assistant = {
> +    members = [
> +      hexa
> +    ];
> +    scope = "Maintain the home-assistant ecosystem";

```suggestion
    scope = "Maintain the Home Assistant ecosystem";
```
