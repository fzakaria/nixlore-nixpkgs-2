From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 17 Feb 2022 11:48:42 +0000
Message-ID: <158554.rc808964812@nixpkgs.nixlore.dev>
In-Reply-To: <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r808964812
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, v2ray
> +, v2ray-geoip
> +, v2ray-domain-list-community
> +, symlinkJoin
> +}:
> +let
> +  pname = "v2raya";
> +  version = "unstable-2022-02-06";

v2rayA has [releases](https://github.com/v2rayA/v2rayA/releases). Why is the unstable one used?
