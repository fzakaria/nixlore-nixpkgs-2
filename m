From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 12:51:29 +0000
Message-ID: <118192.rc605632387@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605632387
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      directory = mkOption {
> +        default = "/var/lib/moodle";
> +        type = types.path;
> +        description = "The path moodle-dl should download course files to.";
> +      };
> +
> +      package = mkOption {

Does this option provide any value? Does the sysadmin have any other options than the default?
