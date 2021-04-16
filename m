From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Fri, 16 Apr 2021 22:21:14 +0000
Message-ID: <119191.rc615148930@nixpkgs.nixlore.dev>
In-Reply-To: <119191.rc615114077@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev> <119191.rc615114077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191#discussion_r615148930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -199,12 +198,10 @@ in {
> [...]
>        '';
>        description = ''
> -        Home Assistant package to use. Tests are automatically disabled, as they take a considerable amout of time to complete.
> +        Home Assistant package to use. By default the tests are disabled, as they take a considerable amout of time to complete.
>          Override <literal>extraPackages</literal> or <literal>extraComponents</literal> in order to add additional dependencies.
>          If you specify <option>config</option> and do not set <option>autoExtraComponents</option>
>          to <literal>false</literal>, overriding <literal>extraComponents</literal> will have no effect.
> -        Avoid <literal>home-assistant.overridePythonAttrs</literal> if you use

Agreed
