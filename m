From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wakapi: init at 2.6.1
Date: Tue, 31 Jan 2023 01:28:24 +0000
Message-ID: <213669.rc1091332382@nixpkgs.nixlore.dev>
In-Reply-To: <213669.patch.eaaaf9216609@nixpkgs.nixlore.dev>
References: <213669@nixpkgs.nixlore.dev> <213669.patch.eaaaf9216609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213669#discussion_r1091332382
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wakapi/default.nix b/pkgs/tools/misc/wakapi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://wakapi.dev/";
> +    changelog = "https://github.com/muety/wakapi/releases/tag/${version}";
> +    description = "A minimalist self-hosted WakaTime-compatible backend for coding statistics";
> +    license = licenses.gpl3;

Use `gpl3Plus` or `gpl3Only` as appropriate. `gpl3` is deprecated.
