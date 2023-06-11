From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.7.4 -> 5.0.7
Date: Sun, 11 Jun 2023 00:18:33 +0000
Message-ID: <237122.rc1225652376@nixpkgs.nixlore.dev>
In-Reply-To: <237122.patch.d2c4d21c2f66@nixpkgs.nixlore.dev>
References: <237122@nixpkgs.nixlore.dev> <237122.patch.d2c4d21c2f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237122#discussion_r1225652376
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -83,8 +83,8 @@ stdenv.mkDerivation rec {
>      description = "Electron based Mastodon, Pleroma and Misskey client for Windows, Mac and Linux";
>      homepage = "https://whalebird.social";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ wolfangaukang colinsane ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
`gpl3` is [deprecated](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206). and looking upstream, they seem to have licensed it under "GPL 3.0" without any mention of "or any later version".
