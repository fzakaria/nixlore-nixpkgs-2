From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 00:54:20 +0000
Message-ID: <150548.rc779961524@nixpkgs.nixlore.dev>
In-Reply-To: <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r779961524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,87 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "pipewire";
> +    repo = "wireplumber";
> +    rev = version;
> +    sha256 = "sha256-y+Gj9EZn67W3U81zXgp+6JAFxZSZTwwT0TB3Kueb/Tw=";
> +  };
> +
> +  outputs = [ "out" "dev" ] ++ lib.optional enableDocs "doc";

This usually goes between `version` and `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
