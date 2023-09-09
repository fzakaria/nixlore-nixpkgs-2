From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Sat, 09 Sep 2023 16:42:41 +0000
Message-ID: <253687.rc1320605883@nixpkgs.nixlore.dev>
In-Reply-To: <253687.rc1320390946@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev> <253687.rc1320390946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#discussion_r1320605883
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -72,7 +62,8 @@ beamPackages.mixRelease {
>    meta = with lib; {
>      license = licenses.agpl3Plus;
>      homepage = "https://plausible.io/";
> -    description = " Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics.";
> +    changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
> +    description = " Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
>      maintainers = with maintainers; [ ];

go for it then. I'll give it a shot to help. [this](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L16062-L16067).

Thanks.
