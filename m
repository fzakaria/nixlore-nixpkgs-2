From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable2-toolchain: init at 2.5.2
Date: Fri, 06 Nov 2020 19:07:19 +0000
Message-ID: <103030.rc518949208@nixpkgs.nixlore.dev>
In-Reply-To: <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
References: <103030@nixpkgs.nixlore.dev> <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103030#discussion_r518949208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ./install-toolchain.sh -D -y -d $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A toolchain for cross-compiling to reMarkable 2 tablets";
> +    homepage = "https://remarkable.engineering/";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.tadfisher ];

```suggestion
    maintainers = with maintainers; [ tadfisher ];
```
