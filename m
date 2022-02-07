From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Mon, 07 Feb 2022 14:45:52 +0000
Message-ID: <125051.rc800727696@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc800289027@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc800289027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r800727696
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -56,28 +56,27 @@ let
> [...]
> +    base = "https://downloads.slack-edge.com";
> +  in {
> +    x86_64-darwin = fetchurl {
> +      url = "${base}/releases/macos/${version}/prod/x64/Slack-${version}-macOS.dmg";
> +      sha256 = x86_64-darwin-sha256;
> +    };
> +    x86_64-linux = fetchurl {
> +      url = "${base}/linux_releases/slack-desktop-${version}-amd64.deb";

 wget https://downloads.slack-edge.com/releases/linux/4.23.0/prod/x64/slack-desktop-4.23.0-amd64.deb
 correct, it works
