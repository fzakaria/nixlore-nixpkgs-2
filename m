From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 14:13:42 +0000
Message-ID: <173484.rc908536703@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908536703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix b/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apple";
> +    repo = "swift-corelibs-libdispatch";
> +    rev = version;
> +    sha256 = "sha256-MbLgmS6qRSRT+2dGqbYTNb5MTM4Wz/grDXFk1kup+jk=";
> +  };
> +
> +  outputs = [ "dev" "out" "man" ];

`outputs` attribute is conventionally located between `name` and `src`, see https://github.com/jtojnar/nixpkgs-hammering/blob/fa0acf3c4e055e90fde1031cf9e5054effbd06e5/explanations/attribute-ordering.md.
