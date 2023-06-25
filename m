From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] try: init at 0.1.0
Date: Sun, 25 Jun 2023 12:40:37 +0000
Message-ID: <239665.rc1241160820@nixpkgs.nixlore.dev>
In-Reply-To: <239665.patch.8d089b409870@nixpkgs.nixlore.dev>
References: <239665@nixpkgs.nixlore.dev> <239665.patch.8d089b409870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239665#discussion_r1241160820
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/try/default.nix b/pkgs/tools/admin/try/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  '';
> +  meta = with lib;{
> +    homepage = "https://github/binpash/try";
> +    description = "Lets you run a command and inspect its effects before changing your live system";
> +    maintainers = with maintainers;[ pasqui23 ];
> +    license = with licenses;[ mit ];
> +    platforms = [ platforms.linux ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/binpash/try";
    description = "Lets you run a command and inspect its effects before changing your live system";
    maintainers = with maintainers; [ pasqui23 ];
    license = with licenses; [ mit ];
    platforms = platforms.linux;
  };
```
