From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dorion: init at 1.0.1
Date: Sat, 02 Sep 2023 21:12:17 +0000
Message-ID: <252627.rc1313992326@nixpkgs.nixlore.dev>
In-Reply-To: <252627.patch.b5088e151c2a@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev> <252627.patch.b5088e151c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627#discussion_r1313992326
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny alternative Discord client with a smaller footprint, themes and plugins, multi-profile, and more!";
> +    homepage = "https://github.com/SpikeHD/Dorion";
> +    maintainers = with maintainers; [knarkzel nyanbinary];
> +    license = licenses.gpl3Only;
> +    sourceProvenance = with sourceTypes; [binaryNativeCode];

```suggestion
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
