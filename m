From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Wed, 05 Apr 2023 23:45:26 +0000
Message-ID: <221750.rc1159139093@nixpkgs.nixlore.dev>
In-Reply-To: <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159139093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -371,6 +371,30 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  ```nix
> +  services.snapper.configs.example = {
> +    subvolume = "/example";
> +    allowUsers = [ "alice" ];
> +    timelineCreate = true;
> +    timelineCleanup = true;
> +  };
> +  ```

Can we condense this a bit?
