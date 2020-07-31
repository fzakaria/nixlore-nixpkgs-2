From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 13:06:54 +0000
Message-ID: <94291.rc463599358@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463563284@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463563284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463599358
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -357,12 +384,22 @@ in
>      };
>  
>      systemd.tmpfiles.rules = [

You mean the `conf`, `custom` and `log` directories? IIRC it does that if you install it through the web wizard but probably not when installing it the way it is installed in nix.

(I'll ask the other maintainers if they know more about this)
