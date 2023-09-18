From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] team-list.nix: nixos-modules -> module-system
Date: Mon, 18 Sep 2023 17:55:51 +0000
Message-ID: <255905.rc1329095271@nixpkgs.nixlore.dev>
In-Reply-To: <255905.rc1328936184@nixpkgs.nixlore.dev>
References: <255905@nixpkgs.nixlore.dev> <255905.rc1328936184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255905#discussion_r1329095271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -638,15 +638,15 @@ with lib.maintainers; {
> [...]
>        infinisil
>        qyliss
>        roberth
>      ];
> -    scope = "Maintain nixpkgs module system internals.";
> -    shortName = "NixOS Modules / internals";
> +    scope = "Maintain Nixpkgs module system internals.";
> +    shortName = "Module system / internals";

```suggestion
    scope = "Maintain the Nixpkgs module system.";
    shortName = "Module system";
```

Fair enough. I think the "internal" should be removed then though, because we also maintain its surface.
