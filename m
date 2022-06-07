From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 23:52:09 +0000
Message-ID: <170953.rc891795668@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891775608@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891775608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891795668
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +        See <link xlink:href="https://dl.photoprism.app/docker/docker-compose.yml"/>
> +        and <link xlink:href="https://github.com/photoprism/photoprism/blob/develop/internal/config/flags.go"/>
> +        for the supported environment variables.
> +      '';
> +    };
> +
> +    package = mkOption {

I can't see a reason not to.

It's just a couple of lines, allows for more flexibility, and exists in most services modules.
![image](https://user-images.githubusercontent.com/5727578/172502317-ced04bb8-6758-4cb1-95ea-c3f5558f9561.png)
