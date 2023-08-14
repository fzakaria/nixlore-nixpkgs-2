From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.1 -> 3.2.3
Date: Mon, 14 Aug 2023 14:13:24 +0000
Message-ID: <249094.rc1293521521@nixpkgs.nixlore.dev>
In-Reply-To: <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
References: <249094@nixpkgs.nixlore.dev> <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249094#discussion_r1293521521
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -48,11 +48,11 @@ stdenv.mkDerivation rec {
> [...]
>            url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
> -          sha256 = "1cfbypn9kh566s09c1bvxswpc0r11pmsvxlh4dixd5s622ia3h7r";
> +          sha256 = "sha256-d8Xv9ecXxkUAIqCS82VKlLNne56hESYvYtSDvNvGul0=";
>          };
>          aarch64-linux = fetchurl {
>            url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
> -          sha256 = "0mb6az0mzjz2zal7igigjcigg3phn2ijfw04igpl7q2rg6ha3z00";
> +          sha256 = "03zk86yjcs7cybgllyndkz7z4lk3v0h7z8g228283q44by37i9na";

```suggestion
          hash = "sha256-yqZ4hl+E4IEEEuKhfyDYY1Lyz5/Nekrf8uxoJr1B8w8=";
```
`nix hash to-sri --type sha256 03zk86yjcs7cybgllyndkz7z4lk3v0h7z8g228283q44by37i9na`
