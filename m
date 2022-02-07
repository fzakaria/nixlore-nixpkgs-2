From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Mon, 07 Feb 2022 03:16:33 +0000
Message-ID: <125051.rc800291077@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc800289027@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc800289027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r800291077
X-GitHub-Login: kirillrdy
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

```
"${base}/releases/linux/${version}/prod/x64/slack-desktop-${version}-amd64.deb"
```
this works for me on linux
