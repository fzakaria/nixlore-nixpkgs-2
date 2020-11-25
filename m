From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-platform: update 5.3.0 -> 5.5.0
Date: Wed, 25 Nov 2020 01:01:16 +0000
Message-ID: <91231.rc530041147@nixpkgs.nixlore.dev>
In-Reply-To: <91231.patch.bbef2162ec41@nixpkgs.nixlore.dev>
References: <91231@nixpkgs.nixlore.dev> <91231.patch.bbef2162ec41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91231#discussion_r530041147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/confluent-platform/default.nix b/pkgs/servers/confluent-platform/default.nix
> @@ -1,39 +1,39 @@
> [...]
> -    )
> -
>      mkdir -p $out
> +
>      cp -R bin etc share src $out
>      rm -rf $out/bin/windows
>  
> +    cp -R $confluentCli confluent-cli

This would be a great usecase for install to also make sure the permissions are correct.
