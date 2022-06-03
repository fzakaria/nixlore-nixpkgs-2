From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:43:04 +0000
Message-ID: <175919.rc888867025@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888841447@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888841447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888867025
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +       inherit (nixosTests) healthchecks;
> +     };
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/healthchecks/healthchecks";
> +      description = "A cron monitoring tool written in Python & Django ";
> +      license = licenses.bsd3;

oh my, thanks for catching!
