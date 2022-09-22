From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 22 Sep 2022 14:01:46 +0000
Message-ID: <191922.rc977696837@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r977696837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +    address = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      description = mdDoc ''
> +        Hostname or IP to listen on.
> +      '';
> +      example = "127.0.1.0";

```suggestion
      example = "127.0.0.1";
```
