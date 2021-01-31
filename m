From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 13:52:27 +0000
Message-ID: <111405.rc567429693@nixpkgs.nixlore.dev>
In-Reply-To: <111405.patch.be212428d381@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.patch.be212428d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567429693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Interactive Go interpreter and debugger with generics and macros";
> +    homepage = "https://github.com/cosmos72/gomacro";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ shofius ];
> +    platforms = platforms.linux;

```suggestion
```

Should work on darwin, too.
