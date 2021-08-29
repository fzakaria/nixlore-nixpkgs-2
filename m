From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwz: init at 0.14
Date: Sun, 29 Aug 2021 09:29:09 +0000
Message-ID: <136078.rc697985843@nixpkgs.nixlore.dev>
In-Reply-To: <136078.patch.e71c3606386e@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev> <136078.patch.e71c3606386e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078#discussion_r697985843
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://sourceware.org/dwz/";
> +    description = "DWARF optimization and duplicate removal tool";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ jbcrail ];
> +    platforms = platforms.all;

I think it only builds on Linux
```suggestion
    platforms = platforms.linux;
```
