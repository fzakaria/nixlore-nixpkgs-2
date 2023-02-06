From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickable: 7.4.0 -> 7.11.0
Date: Mon, 06 Feb 2023 02:17:58 +0000
Message-ID: <214717.rc1096886111@nixpkgs.nixlore.dev>
In-Reply-To: <214717.rc1096883665@nixpkgs.nixlore.dev>
References: <214717@nixpkgs.nixlore.dev> <214717.rc1096883665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214717#discussion_r1096886111
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
> @@ -7,17 +7,19 @@
>  , jsonschema
>  , argcomplete
>  , pytestCheckHook
> +, watchdog

Accidentally removed its' use when reverting formatting.

Added it back to propagatedBuildInputs.
