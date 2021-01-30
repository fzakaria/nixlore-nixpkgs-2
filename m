From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 30 Jan 2021 13:46:55 +0000
Message-ID: <109393.rc567248032@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157775@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567248032
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +      wantedBy = [ "bee.service" ];
> +      serviceConfig = {
> +        ExecStart = [
> +          "${pkgs.bee-clef}/clef-service start"
> +        ];
> +        ExecStop = [
> +          "${pkgs.bee-clef}/clef-service stop"
> +        ];

what do you mean by that? (i'm no expert of systemd)
