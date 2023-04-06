From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ronin: init at 2.0.1
Date: Thu, 06 Apr 2023 15:22:06 +0000
Message-ID: <224580.rc1159950767@nixpkgs.nixlore.dev>
In-Reply-To: <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
References: <224580@nixpkgs.nixlore.dev> <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224580#discussion_r1159950767
X-GitHub-Login: Ch1keen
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

Should I replace this line with "Free and Open Source Ruby toolkit for security research and development"?
