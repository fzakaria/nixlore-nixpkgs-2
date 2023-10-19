From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/microbin: init
Date: Thu, 19 Oct 2023 12:40:55 +0000
Message-ID: <255641.rc1365463918@nixpkgs.nixlore.dev>
In-Reply-To: <255641.patch.32a04e9a8486@nixpkgs.nixlore.dev>
References: <255641@nixpkgs.nixlore.dev> <255641.patch.32a04e9a8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255641#discussion_r1365463918
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin/default.nix b/nixos/modules/services/web-apps/microbin/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    dataDir = lib.mkOption {
> +      type = types.str;
> +      default = "/var/lib/microbin";
> +      description = "The directory where Microbin data is stored";
> +    };
> +    cli-args = mkOption {
> +      type = types.str;
> +      description = "See https://microbin.eu/documentation/";

```suggestion
      description = ''
        Arguments to provide to the program
      
        See <https://microbin.eu/documentation/> for a list of possible arguments.
      '';
```
