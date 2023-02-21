From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 11:27:09 +0000
Message-ID: <217249.rc1112927432@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112703120@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112703120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112927432
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26722,13 +26727,17 @@ with pkgs;
> [...]
> +    withKmod = true;
> +    withPam = true;
>      withTpm2Tss = true;
>    };
>    systemdStage1Network = systemdStage1.override {
>      pname = "systemd-stage-1-network";
>      withNetworkd = true;
> +    withLibidn2 = true;

I think so, yes.
