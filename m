From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Tue, 20 Apr 2021 17:04:09 +0000
Message-ID: <119895.rc616878374@nixpkgs.nixlore.dev>
In-Reply-To: <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r616878374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
> +    homepage = "https://github.com/8go/matrix-commander";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.seb314 ];

```suggestion
  meta = with lib; {
    description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
    homepage = "https://github.com/8go/matrix-commander";
    license = licenses.gpl3;
    platforms = platforms.linux;
    maintainers = [ maintainers.seb314 ];
```

gpl3Only or gpl3Plus?
