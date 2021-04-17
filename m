From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:23:42 +0000
Message-ID: <119719.rc615280377@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile/seafile-server.nix b/pkgs/servers/seafile/seafile-server.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    description =
> +      "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
> +    homepage = "https://github.com/haiwen/seafile-server";
> +    license = lib.licenses.agpl3;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ greizgh ];

```suggestion
  meta = with lib; {
    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
    homepage = "https://github.com/haiwen/seafile-server";
    license = licenses.agpl3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ greizgh ];
```
