From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylogPlugins.smseagle: init at 1.0.1
Date: Fri, 09 Jun 2023 19:37:08 +0000
Message-ID: <232273.rc1224693020@nixpkgs.nixlore.dev>
In-Reply-To: <232273.patch.7b4c00c8a72e@nixpkgs.nixlore.dev>
References: <232273@nixpkgs.nixlore.dev> <232273.patch.7b4c00c8a72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232273#discussion_r1224693020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
> @@ -216,6 +216,19 @@ in {
> [...]
> +    name = "graylog-smseagle-${version}";
> +    pluginName = "graylog-plugin-smseagle";
> +    version = "1.0.1";
> +    src = fetchurl {
> +      url = "https://bitbucket.org/proximus/smseagle-graylog/raw/b99cfc349aafc7c94d4c2503f7c3c0bde67684d1/jar/graylog-plugin-smseagle-1.0.1.jar";
> +      sha256 = "sha256-rvvftzPskXRGs1Z9dvd/wFbQoIoNtEQIFxMIpSuuvf0=";
> +    };
> +    meta = {

we should start to at least fill meta.license
