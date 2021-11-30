From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 17:32:48 +0000
Message-ID: <147408.rc759510221@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.aa4477e9f128@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.aa4477e9f128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759510221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,164 @@
> [...]
> +          proxy_send_timeout 10m;
> +          keepalive_timeout 10m;
> +        '';
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "lms") {
> +      ${cfg.user} = {

```suggestion
      "${cfg.user}" = {
```
Is that fixing the syntax highlighting issue?
