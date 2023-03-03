From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3.pkgs: Migrate fetchers to use hash
Date: Fri, 03 Mar 2023 02:41:21 +0000
Message-ID: <219276.rc1123972500@nixpkgs.nixlore.dev>
In-Reply-To: <219276.patch.f2f539595ea4@nixpkgs.nixlore.dev>
References: <219276@nixpkgs.nixlore.dev> <219276.patch.f2f539595ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219276#discussion_r1123972500
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -2,22 +2,22 @@
>  let
>    docker_compose = changeVersion (with localPython.pkgs; docker-compose_1.override {
>      inherit colorama pyyaml six dockerpty docker jsonschema requests websocket-client paramiko;
> -  }).overridePythonAttrs "1.25.5" "1ijhg93zs3lswkljnm0rhww7gdy0g94psvsya2741prz2zcbcbks";
> +  }).overridePythonAttrs "1.25.5" "sha256-ei622Bc/30COUF5vfUl6wLd3OIcZVCvp5JoO/Ud6UMY=";

Here.
