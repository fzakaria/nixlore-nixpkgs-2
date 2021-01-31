From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unit: add stateDir and logDir types
Date: Sun, 31 Jan 2021 12:25:53 +0000
Message-ID: <111439.rc567418512@nixpkgs.nixlore.dev>
In-Reply-To: <111439.patch.4e353723d6d0@nixpkgs.nixlore.dev>
References: <111439@nixpkgs.nixlore.dev> <111439.patch.4e353723d6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111439#discussion_r567418512
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -28,10 +28,12 @@ in {
> [...]
>        };
>        stateDir = mkOption {
> +        type = types.str;
>          default = "/var/spool/unit";
>          description = "Unit data directory.";
>        };
>        logDir = mkOption {
> +        type = types.str;

```suggestion
        type = types.path;
```
