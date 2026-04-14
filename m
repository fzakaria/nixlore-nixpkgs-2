From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 14:40:25 +0000
Message-ID: <181866.rc3080279943@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.23b26704cef8@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.23b26704cef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3080279943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faun/package.nix b/pkgs/by-name/fa/faun/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/WickedSmoke/faun";
> +    description = "A high-level C audio library";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with maintainers; [ mausch ];
> +    platforms = with platforms; unix;

```suggestion
  meta = {
    homepage = "https://codeberg.org/WickedSmoke/faun";
    description = "High-level C audio library";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ mausch ];
    platforms = with lib.platforms; unix;
```
