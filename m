From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Thu, 13 Oct 2022 15:34:13 +0000
Message-ID: <189269.rc994809392@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r994809392
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,63 @@
> [...]
> +    settings = mkOption {
> +      type = types.submodule { freeformType = settingsFormat.type; };
> +
> +      default = { };
> +
> +      description = mdDoc ''
> +        Configuration for ntfy.sh, supported values are [here](https://ntfy.sh/docs/config/#config-options).
> +      '';

```suggestion
      '';
      example = {
        listen-http = ":8080";
      };
```
