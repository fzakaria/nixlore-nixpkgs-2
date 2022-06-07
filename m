From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 23:47:52 +0000
Message-ID: <170953.rc891793937@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891775446@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891775446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891793937
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +    siteCaption = mkOption {
> +      type = types.str;
> +      default = "Browse Your Life";
> +      description = "Web UI caption.";
> +    };
> +
> +    extraEnv = mkOption {

Yup, I agree. I'll go and make the change.
