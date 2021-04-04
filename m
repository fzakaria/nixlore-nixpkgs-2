From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 12:14:41 +0000
Message-ID: <118437.rc606793174@nixpkgs.nixlore.dev>
In-Reply-To: <118437.patch.e643bb67fe25@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev> <118437.patch.e643bb67fe25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#discussion_r606793174
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd2/separate.nix b/nixos/modules/services/web-servers/apache-httpd2/separate.nix
> @@ -0,0 +1,48 @@
> +{ lib }:
> +with lib;
> +rec {
> +  runtimeDir = "/run/httpd";
> +
> +  configParser = config:

It looks like `<RequireAny>` and `<RequireAll>` aren't supported yet. How would those look in this new configuration?
