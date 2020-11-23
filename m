From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Mon, 23 Nov 2020 19:03:11 +0000
Message-ID: <104054.rc528930692@nixpkgs.nixlore.dev>
In-Reply-To: <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r528930692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A program for retrieving mail";
> +    homepage = "https://getmail6.org";
> +    updateWalker = true;
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

```suggestion
```
I recently learned that this is not required.
