From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 13:43:38 +0000
Message-ID: <178052.rc906078037@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r906078037
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
> @@ -0,0 +1,135 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = "polaris";
> +        description = "Group under which Polaris is run.";
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

```suggestion
        type = types.port;
```
