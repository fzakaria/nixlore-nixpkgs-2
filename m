From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Fri, 06 Nov 2020 22:49:14 +0000
Message-ID: <103037.rc519043448@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519023905@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519023905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519043448
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,43 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/ProtonMail/proton-bridge";
> +    changelog = "https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md";
> +    downloadPage = "https://github.com/ProtonMail/proton-bridge/releases";
> +    license = licenses.gpl3;
>      platforms = [ "x86_64-linux" ];
>      maintainers = with maintainers; [ lightdiscord ];
> +    description = "Bridge for e-mail clients";

Exactly, should I write something like "ProtonMail Bridge for e-mail clients" ? But in this case it may conflict with the requirement of [meta.description should not start with the package name](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) ?
