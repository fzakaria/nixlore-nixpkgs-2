From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 18:51:09 +0000
Message-ID: <194070.rc985280509@nixpkgs.nixlore.dev>
In-Reply-To: <194070.rc985277485@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.rc985277485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985280509
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-rfN4QERs1H1G7ZZim//78vlxbYfU4Cx7SYYUz/QLKeU=";
> +
> +  meta = with lib; {
> +    description = "Alternative to *fetch, uwuifies all stats";
> +    homepage = "https://github.com/netthier/owofetch-rs";
> +    license = licenses.gpl3;

You are right: there is no indication either way. `only` is the more prudent interpretation then.
