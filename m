From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Tue, 13 Apr 2021 02:52:17 +0000
Message-ID: <118192.rc612091060@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r612091060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,82 @@
> [...]
> +      isSystemUser = true;
> +      home = cfg.directory;
> +    };
> +
> +    users.groups.moodle-dl = {};
> +
> +    systemd.services.moodle-dl = {
> +      enable = true;

Could you please add a `description`. Also, the `enable` isn't required because it is implied.
