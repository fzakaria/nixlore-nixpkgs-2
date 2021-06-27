From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: requires setuptools
Date: Sun, 27 Jun 2021 20:59:53 +0000
Message-ID: <128449.rc659375528@nixpkgs.nixlore.dev>
In-Reply-To: <128449.rc659364273@nixpkgs.nixlore.dev>
References: <128449@nixpkgs.nixlore.dev> <128449.rc659364273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128449#discussion_r659375528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -252,6 +252,7 @@ in with py.pkgs; buildPythonApplication rec {
>      pyyaml
>      requests
>      ruamel_yaml
> +    setuptools

Or maybe we should make an upstream PR adding it?
