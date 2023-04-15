From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stargazer: init at 1.0.5
Date: Sat, 15 Apr 2023 04:13:25 +0000
Message-ID: <226221.rc1167370433@nixpkgs.nixlore.dev>
In-Reply-To: <226221.patch.f84059f00126@nixpkgs.nixlore.dev>
References: <226221@nixpkgs.nixlore.dev> <226221.patch.f84059f00126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226221#discussion_r1167370433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast and easy to use Gemini server";
> +    homepage = "https://sr.ht/~zethra/stargazer/";
> +    license = licenses.agpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ gaykitty ];

```suggestion
    maintainers = with maintainers; [ gaykitty ];
    platforms = platforms.linux;
```
