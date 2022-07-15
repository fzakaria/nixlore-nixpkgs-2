From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Fri, 15 Jul 2022 07:39:53 +0000
Message-ID: <179772.rc921899012@nixpkgs.nixlore.dev>
In-Reply-To: <179772.rc920029767@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.rc920029767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r921899012
X-GitHub-Login: roberth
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

> It does not.

Ok. That can be done in another PR if desirable.



> we may develop a uniform way to obtain revisions

Sounds good, but these are all quite independent problems. It's best to resolve them in separate PRs, so that maintainers don't need to keep (in the limit) all of NixOS in their head in order to approve them.
