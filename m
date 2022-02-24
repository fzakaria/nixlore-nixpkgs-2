From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 24 Feb 2022 12:40:19 +0000
Message-ID: <158554.rc813839736@nixpkgs.nixlore.dev>
In-Reply-To: <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r813839736
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        paths = [ v2ray-geoip v2ray-domain-list-community ];
> +      }}/share
> +  '';
> +  meta = with lib; {
> +    description = "A Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel";
> +    homepage = "https://github.com/v2rayA/v2rayA";
> +    mainProgram = "v2rayA";
> +    license = licenses.agpl3;

`agpl3` is deprecated, please use `agpl3Only` or `agpl3Plus`.
