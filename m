From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unused: init at 0.2.0
Date: Sat, 19 Dec 2020 07:52:23 +0000
Message-ID: <107143.rc546207650@nixpkgs.nixlore.dev>
In-Reply-To: <107143.rc545893890@nixpkgs.nixlore.dev>
References: <107143@nixpkgs.nixlore.dev> <107143.rc545893890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107143#discussion_r546207650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0ympdwqv9l66cn1cmg7g2d1rsq34a2bp5yv22ljr859hbk3w1jbq";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +
> +  cargoSha256 = "1scs4yjf70k54i94d520xkd1q4wbqfcs5048j7zhiphmkykx22br";
> +
> +  meta = with lib; {

Oh. I pasted something from my clipboard here. Meant to be stdenv.
