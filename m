From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.1 -> 3.2.3
Date: Mon, 14 Aug 2023 14:13:32 +0000
Message-ID: <249094.rc1293521682@nixpkgs.nixlore.dev>
In-Reply-To: <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
References: <249094@nixpkgs.nixlore.dev> <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249094#discussion_r1293521682
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -48,11 +48,11 @@ stdenv.mkDerivation rec {
>        {
>          x86_64-linux = fetchurl {
>            url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
> -          sha256 = "1cfbypn9kh566s09c1bvxswpc0r11pmsvxlh4dixd5s622ia3h7r";
> +          sha256 = "sha256-d8Xv9ecXxkUAIqCS82VKlLNne56hESYvYtSDvNvGul0=";

```suggestion
          hash = "sha256-d8Xv9ecXxkUAIqCS82VKlLNne56hESYvYtSDvNvGul0=";
```
