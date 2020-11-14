From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 09:04:00 +0000
Message-ID: <103705.rc523396855@nixpkgs.nixlore.dev>
In-Reply-To: <103705.rc523335846@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.rc523335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523396855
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

In fact I am not sure how to make it a default version, still allowing the admin to tweak it
