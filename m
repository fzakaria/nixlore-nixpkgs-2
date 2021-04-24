From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 12:38:40 +0000
Message-ID: <120440.rc619654237@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619634465@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619634465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619654237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -43,50 +54,138 @@ in
> [...]
> +    };
> +
>      environment.systemPackages = [ cfg.package ];
> 
>      users.users.radicale =
>        { uid = config.ids.uids.radicale;
>          description = "radicale user";
>          home = "/var/lib/radicale";

Yes, see the list of todos at the very top. I will add a changelog entry once we decided on what the changes will be.
