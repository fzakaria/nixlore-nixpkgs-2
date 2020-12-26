From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.ghr: init at 0.13.0
Date: Sat, 26 Dec 2020 21:20:28 +0000
Message-ID: <107660.rc549032655@nixpkgs.nixlore.dev>
In-Reply-To: <107660.patch.0c971e7bc5a6@nixpkgs.nixlore.dev>
References: <107660@nixpkgs.nixlore.dev> <107660.patch.0c971e7bc5a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107660#discussion_r549032655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghr/default.nix b/pkgs/applications/version-management/git-and-tools/ghr/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tcnksm/ghr";
> +    description = "Upload multiple artifacts to GitHub Release in parallel";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.ivar ];
> +    platforms = platforms.unix;

```suggestion
```

Already set by buildGoModule.
