From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] team-list.nix: nixos-modules -> module-system
Date: Mon, 18 Sep 2023 17:18:50 +0000
Message-ID: <255905.rc1329057712@nixpkgs.nixlore.dev>
In-Reply-To: <255905.rc1328936184@nixpkgs.nixlore.dev>
References: <255905@nixpkgs.nixlore.dev> <255905.rc1328936184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255905#discussion_r1329057712
X-GitHub-Login: roberth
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

By saying "out of scope are NixOS module themselves" you've basically negated "and its use in NixOS".
Some care for callers is implied by virtue of being a library, so I don't think we need to try to describe that here, in a roundabout way.
