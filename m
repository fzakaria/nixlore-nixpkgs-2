From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: manual improvements & pass secrets via the environment to `nextcloud-occ`
Date: Fri, 08 Oct 2021 16:32:06 +0000
Message-ID: <140775.rc725153489@nixpkgs.nixlore.dev>
In-Reply-To: <140775.rc724578698@nixpkgs.nixlore.dev>
References: <140775@nixpkgs.nixlore.dev> <140775.rc724578698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140775#discussion_r725153489
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -321,8 +321,8 @@ in {
>              This mounts a bucket on an Amazon S3 object storage or compatible
>              implementation into the virtual filesystem.
> 
> -            See nextcloud's documentation on "Object Storage as Primary
> -            Storage" for more details.
> +            Further details about this feature can be found in the
> +            <link xlink:href="https://docs.nextcloud.com/server/22/admin_manual/configuration_files/primary_storage.html">upstream documentation</link>.

I'm not a big fan of having config-values in option declarations, this only causes unnecessary manual rebuilds.
