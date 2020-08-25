From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viw: init at 20171029
Date: Tue, 25 Aug 2020 14:54:30 +0000
Message-ID: <96285.rc476513277@nixpkgs.nixlore.dev>
In-Reply-To: <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
References: <96285@nixpkgs.nixlore.dev> <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96285#discussion_r476513277
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/viw/default.nix b/pkgs/applications/editors/viw/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -m 755 viw ${placeholder "out"}/bin
> +    install -m 644 README.md ${placeholder "out"}/share/doc/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "VI Worsened, a fun and light clone of VI";
> +    homepage = "https://github.com/lpan/viw";
> +    license = licenses.gpl3;

`gpl3` is deprecated, use `gpl3Only` or `gpl3Plus`.
