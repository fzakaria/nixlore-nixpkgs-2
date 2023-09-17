From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Sun, 17 Sep 2023 14:44:30 +0000
Message-ID: <253451.rc1328102778@nixpkgs.nixlore.dev>
In-Reply-To: <253451.patch.e1952fe609b4@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev> <253451.patch.e1952fe609b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#discussion_r1328102778
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/machine-info.nix b/nixos/modules/misc/machine-info.nix
> @@ -0,0 +1,83 @@
> [...]
> +    iconName = mkVarOption ''
> +      An icon identifying this machine according to the [XDG Icon Naming
> +      Specification].
> +
> +      [XDG Icon Naming Specification]: https://specifications.freedesktop.org/icon-naming-spec/icon-naming-spec-latest.html
> +    '';
> +
> +    chassis = mkVarOption ''

Since this field only allows specific values, this option should be of type `enum` and list the allowed values.
