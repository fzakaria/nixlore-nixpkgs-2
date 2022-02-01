From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:42:41 +0000
Message-ID: <157693.rc796998659@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796998659
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +    RAILS_SERVE_STATIC_FILES="true";
> +    RAILS_LOG_TO_STDOUT="true";
> +  };
> +in {
> +
> +  options = {
> +    services.zammad = {
> +      enable = lib.mkEnableOption "Zammad, a web-based, open source user support/ticketing solution.";

```suggestion
      enable = lib.mkEnableOption "Zammad, a web-based, open source user support/ticketing solution";
```
