From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 14:42:20 +0000
Message-ID: <181866.rc3080292932@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3080292932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://xu4.sourceforge.net/";
> +    description = "Remake of the computer game Ultima IV";
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ mausch ];

```suggestion
  meta = {
    homepage = "https://xu4.sourceforge.net/";
    description = "Remake of the computer game Ultima IV";
    license = lib.licenses.gpl2Plus;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ mausch ];
```
