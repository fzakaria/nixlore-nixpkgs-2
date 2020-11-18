From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kenlm: init at unstable-2020-11-14
Date: Wed, 18 Nov 2020 00:20:02 +0000
Message-ID: <103858.rc525612090@nixpkgs.nixlore.dev>
In-Reply-To: <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev> <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858#discussion_r525612090
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kenlm/default.nix b/pkgs/tools/text/kenlm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "${pname}";
> +    rev = "d70e28403f07e88b276c6bd9f162d2a428530f2e";
> +    sha256 = "1ia9mj1cqd4bg6311fpay05awnx8kmmqb53jwq9yhv7kcvsa6yay";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost eigen xz zlib bzip2 ];
> +  doCheck = true;

Would be nice if this were moved down once, for spacing.
