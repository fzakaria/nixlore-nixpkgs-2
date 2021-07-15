From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ookla-speedtest: init at 1.0.0
Date: Thu, 15 Jul 2021 21:53:51 +0000
Message-ID: <130300.rc670830038@nixpkgs.nixlore.dev>
In-Reply-To: <130300.patch.d1b373ba78ca@nixpkgs.nixlore.dev>
References: <130300@nixpkgs.nixlore.dev> <130300.patch.d1b373ba78ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130300#discussion_r670830038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Command line internet speedtest tool by Ookla";
> +    homepage = "https://www.speedtest.net/apps/cli";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ kranzes ];
> +    platforms = builtins.attrNames srcs;

```suggestion
    platforms = lib.attrNames srcs;
```
