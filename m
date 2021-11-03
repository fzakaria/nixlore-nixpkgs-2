From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filebeat service
Date: Wed, 03 Nov 2021 17:07:19 +0000
Message-ID: <144122.rc742158454@nixpkgs.nixlore.dev>
In-Reply-To: <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
References: <144122@nixpkgs.nixlore.dev> <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144122#discussion_r742158454
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +      stateDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/filebeat";
> +        description = "The state directory. filebeat's own logs and other data are stored here.";
> +      };
> +
> +      extraConfig = mkOption {

```suggestion
      settings = mkOption {
```

This is commonly called settings now, see rfc 42
