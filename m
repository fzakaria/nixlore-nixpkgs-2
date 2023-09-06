From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 12:09:40 +0000
Message-ID: <253610.rc1317183667@nixpkgs.nixlore.dev>
In-Reply-To: <253610@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317183667
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zeronsd/default.nix b/pkgs/servers/zeronsd/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "A DNS server for ZeroTier users";
> +    homepage = "https://github.com/zerotier/zeronsd";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];

please add yourself to the maintainers list and then add yourself here
