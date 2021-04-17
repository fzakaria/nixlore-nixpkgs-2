From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:25:27 +0000
Message-ID: <119719.rc615280577@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile/default.nix b/pkgs/servers/seafile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description =
> +      "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
> +    homepage = "https://github.com/haiwen/seafile";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ greizgh ];

```suggestion
  meta = {
    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
    homepage = "https://github.com/haiwen/seafile";
    license = licenses.gpl2;
    platforms = platforms.linux;
    maintainers = with maintainers; [ greizgh ];
```

gpl2Only or gpl2Plus?
