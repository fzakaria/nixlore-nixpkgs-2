From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Wed, 23 Dec 2020 19:59:26 +0000
Message-ID: <107478.rc548188582@nixpkgs.nixlore.dev>
In-Reply-To: <107478.patch.b49473e6679c@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.patch.b49473e6679c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r548188582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  meta = with stdenv.lib; {
> +    platforms = ["x86_64-linux"];
> +    license = stdenv.lib.licenses.unfree;

```suggestion
    license = licenses.unfree;
```
