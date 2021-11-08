From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 14:36:01 +0000
Message-ID: <145035.rc744783586@nixpkgs.nixlore.dev>
In-Reply-To: <145035.rc744721610@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.rc744721610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744783586
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = "webdav";
> +        description = "Group under which WebDAV runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = types.anything;

In this scenario `format.type` is a nix attribute set and will generate a `yaml` file. See above declaration: `format = pkgs.formats.yaml {};`.
