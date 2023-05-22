From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ronin: init at 2.0.1
Date: Mon, 22 May 2023 04:23:17 +0000
Message-ID: <224580.rc1199940238@nixpkgs.nixlore.dev>
In-Reply-To: <224580.rc1159950767@nixpkgs.nixlore.dev>
References: <224580@nixpkgs.nixlore.dev> <224580.rc1159950767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224580#discussion_r1199940238
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    "ronin-payloads"
> +    "ronin-repos"
> +    "ronin-vulns"
> +    "ronin-web"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Ronin is a free and Open Source Ruby toolkit for security research and development";

Yes please. In general the `description` field should not include the package name.
