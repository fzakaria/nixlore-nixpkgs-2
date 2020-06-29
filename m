From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Mon, 29 Jun 2020 22:13:23 +0000
Message-ID: <91738.rc447284895@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447284895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "diamondburned";
> +    repo = "gtkcord3";
> +    rev = "v${version}";
> +    sha256 = "0n9600s50zpx8kv89icrlxarm3633gnizg1sq1zpask8bbv2xnfd";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig go ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
