From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Fri, 11 Aug 2023 17:00:51 +0000
Message-ID: <246382.rc1291594244@nixpkgs.nixlore.dev>
In-Reply-To: <246382.rc1290237614@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.rc1290237614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1291594244
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "mitm6"
> +  ];
> +
> +  meta = {
> +    description = "DHCPv6 network spoofing application";
> +    homepage = "https://github.com/dirkjanm/mitm6";
> +    changelog = "https://github.com/dirkjanm/mitm6/releases/tag/v${version}";
> +    license = lib.licenses.gpl2Plus;

Done.
