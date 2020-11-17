From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Tue, 17 Nov 2020 19:23:48 +0000
Message-ID: <103705.rc525427030@nixpkgs.nixlore.dev>
In-Reply-To: <103705.rc523335846@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.rc523335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r525427030
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plikd.nix b/nixos/modules/services/misc/plikd.nix
> @@ -0,0 +1,84 @@
> [...]
> +        type = types.str;
> +        default = "plikd";
> +        description = "User account under which Plikd runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = format.type;
> +        default = {

I have a doubt, did you mean option or config ?
