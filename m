From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsysmon: init at 0.1.0
Date: Tue, 23 Aug 2022 16:31:07 +0000
Message-ID: <188042.rc952858483@nixpkgs.nixlore.dev>
In-Reply-To: <188042.patch.5822b984c305@nixpkgs.nixlore.dev>
References: <188042@nixpkgs.nixlore.dev> <188042.patch.5822b984c305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188042#discussion_r952858483
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/wsysmon/default.nix b/pkgs/tools/system/wsysmon/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A windows task manager clone for Linux";
> +    homepage = "https://github.com/SlyFabi/WSysMon";
> +    license = [ licenses.mit ];
> +    platforms = platforms.linux;
> +    maintainers = [ "totoroot" ];

Please add yourself to `maintainers/maintainer-list.nix` and reuse the data from `lib.maintainers.totoroot` here.
