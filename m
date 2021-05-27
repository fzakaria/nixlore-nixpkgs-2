From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Thu, 27 May 2021 16:03:39 +0000
Message-ID: <124602.rc640765238@nixpkgs.nixlore.dev>
In-Reply-To: <124602.patch.76d987904029@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.patch.76d987904029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r640765238
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -574,6 +574,9 @@ in {
>      # for backwards compatibility
>      system.activationScripts.groups = stringAfter [ "users" ] "";
>  
> +    # Used in nixos-install
> +    system.build.users-groups-spec = spec;

I am afraid that I implemented this `build` option and it isn't clear to me what is happening here. Can you help?
