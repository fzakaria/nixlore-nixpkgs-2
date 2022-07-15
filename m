From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Fri, 15 Jul 2022 12:00:37 +0000
Message-ID: <179772.rc922099082@nixpkgs.nixlore.dev>
In-Reply-To: <179772.rc920029767@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.rc920029767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r922099082
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +      type = types.attrsOf types.anything;
> +      default = {};
> +      example = "self.sourceInfo";
> +      description = ''
> +        The source information of a flake-based NixOS configuration.
> +        If set, the attribute <literal>configurationRevision</literal>
> +        will appear properly in the output of
> +        <literal>nixos-version --json</literal>.

Sure, there will be at least three PRs: this one, one for obtaining revisions, and another one for applying the feature. I will try to write a detailed design later.
