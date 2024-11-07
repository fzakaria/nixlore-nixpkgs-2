From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoview: init at 2.3.13
Date: Thu, 07 Nov 2024 07:47:42 +0000
Message-ID: <240207.rc1832200087@nixpkgs.nixlore.dev>
In-Reply-To: <240207.patch.d7d4f598de9d@nixpkgs.nixlore.dev>
References: <240207@nixpkgs.nixlore.dev> <240207.patch.d7d4f598de9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240207#discussion_r1832200087
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoview/package.nix b/pkgs/by-name/ph/photoview/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://photoview.github.io/";
> +    description = "Photo gallery for self-hosted personal servers";
> +    platforms = platforms.unix;
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ samw ];

```suggestion
  meta = {
    homepage = "https://photoview.github.io/";
    description = "Photo gallery for self-hosted personal servers";
    platforms = lib.platforms.unix;
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ samw ];
```
