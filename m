From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramfetch: init at 1.1.0
Date: Sat, 18 Mar 2023 13:59:28 +0000
Message-ID: <221289.rc1141023660@nixpkgs.nixlore.dev>
In-Reply-To: <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
References: <221289@nixpkgs.nixlore.dev> <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221289#discussion_r1141023660
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ramfetch/default.nix b/pkgs/tools/misc/ramfetch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool which displays memory info";
> +    homepage = "https://codeberg.org/o69mar/ramfetch";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.markbeep ];

```suggestion
    maintainers = [ lib.maintainers.markbeep ];
```
