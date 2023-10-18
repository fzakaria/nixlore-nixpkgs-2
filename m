From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 18 Oct 2023 20:16:58 +0000
Message-ID: <257733.rc1364485984@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1360576209@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1360576209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1364485984
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        Type = "simple";
> +        Restart = "on-failure";
> +        ExecStartPre = [
> +          "${pkgs.coreutils}/bin/mkdir -p ${cfg.dataDir}/.local/share/Tachidesk"

I am not sure on how to use it, I tried something and it works so I guess it's okay
