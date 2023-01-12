From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.13.1 -> 2.14
Date: Thu, 12 Jan 2023 12:18:40 +0000
Message-ID: <208291.rc1068054909@nixpkgs.nixlore.dev>
In-Reply-To: <208291.rc1067562927@nixpkgs.nixlore.dev>
References: <208291@nixpkgs.nixlore.dev> <208291.rc1067562927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208291#discussion_r1068054909
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcms2/default.nix b/pkgs/development/libraries/lcms2/default.nix
> @@ -1,24 +1,32 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +    extraArgs = [ "--version-regex" "lcms([0-9.]+)" ];
> +  };
> +
>    meta = with lib; {
>      description = "Color management engine";
>      homepage = "http://www.littlecms.com/";

Fixed
