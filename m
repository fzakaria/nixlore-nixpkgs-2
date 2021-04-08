From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:15:18 +0000
Message-ID: <116578.rc610021063@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610021063
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +      default = 1880;
> +      description = "Listening port.";
> +    };
> +
> +    userDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/node-red";
> +      description = "the directory to store all user data, such as flow and credential files and all library data.";

```suggestion
      description = "The directory to store all user data, such as flow and credential files and all library data.";
```
