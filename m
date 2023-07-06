From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Thu, 06 Jul 2023 23:16:41 +0000
Message-ID: <241974.rc1255014179@nixpkgs.nixlore.dev>
In-Reply-To: <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1255014179
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Odd Job Daemon";
> +    homepage = "https://pagure.io/oddjob";
> +    changelog = "https://pagure.io/oddjob/blob/c539e931b6dac3f1dd51cd54696adf918fad0053/f/ChangeLog";
> +    license = licenses.bsd0;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ SohamG ];
> +  };

```suggestion
  meta = {
    description = "Odd Job Daemon";
    homepage = "https://pagure.io/oddjob";
    license = lib.licenses.bsd0;
    maintainers = with lib.maintainers; [ SohamG ];
    platforms = lib.platforms.linux;
  };
```
