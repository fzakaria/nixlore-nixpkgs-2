From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add serokell team, move various packages to it
Date: Mon, 10 May 2021 16:46:26 +0000
Message-ID: <122458.rc629514740@nixpkgs.nixlore.dev>
In-Reply-To: <122458.patch.648eada1c313@nixpkgs.nixlore.dev>
References: <122458@nixpkgs.nixlore.dev> <122458.patch.648eada1c313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122458#discussion_r629514740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -178,4 +178,13 @@ with lib.maintainers; {
>      ];
>      scope = "Maintain SageMath and the dependencies that are likely to break it.";
>    };
> +
> +  serokell = {
> +    # Verify additions by checking commit signature from an already existing member of the team.

```suggestion
    # Verify additions by approval of an already existing member of the team.
```
