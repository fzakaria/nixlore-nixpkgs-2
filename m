From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sat, 04 May 2024 20:32:31 +0000
Message-ID: <216230.rc1590127248@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1105534322@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1105534322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1590127248
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      vault-agent = 327;

> What is "dynamic assignment (distinct from DynamicUser!)"?
> 
> If you mean just declaring a `users.users.*` without specifying an ID, and letting NixOS create a user with arbitray ID

Yes, exactly that.

Not sure what to tell you @nh2, but this is policy in nixpkgs.

IIRC this is only really mentioned in https://github.com/NixOS/nixpkgs/blob/a1fd087b05f9061cb75d8e912d9cc879bb24ee2b/nixos/modules/misc/ids.nix#L1-L10 and has no dedicated manual section or anything.
