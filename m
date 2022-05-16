From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 16 May 2022 08:30:45 +0000
Message-ID: <168168.rc873459826@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc871040556@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc871040556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r873459826
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.strMatching "[0-7]{1,5}";

yes, but what is [perls `oct`](https://perldoc.perl.org/functions/oct) doing with a minus sign or an equals sign?
with "i think chmod only takes four digits" i was talking about the [chmod perl](https://perldoc.perl.org/functions/chmod) function you are using, not the chmod application.
