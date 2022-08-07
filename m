From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 17:55:03 +0000
Message-ID: <171949.rc939701907@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939701907
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
> @@ -0,0 +1,200 @@
> [...]
> +{
> +  options.services.hadoop = {
> +
> +    gatewayRole.enableHbaseCli = mkOption {
> +      description = "Whether to enable HBase CLI tools";
> +      default = false;
> +      type = types.bool;
> +    };

```suggestion
    gatewayRole.enableHbaseCli = mkEnableOption "HBase CLI tools";
```
