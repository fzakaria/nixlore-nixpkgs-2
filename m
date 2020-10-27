From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 15:46:56 +0000
Message-ID: <101796.rc512807982@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r512807982
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gfm/default.nix b/pkgs/applications/science/math/gfm/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    changelog = "http://lpg.ticalc.org/prj_tilp/news.html";
> +    description = "Group File Manager (GFM) allows manipulation of single/group/tigroup files";
> +    homepage = "http://lpg.ticalc.org/prj_gfm/index.html";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ siraben luc65r ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = with platforms; linux ++ darwin;
```
