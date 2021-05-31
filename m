From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Mon, 31 May 2021 11:35:55 +0000
Message-ID: <125052.rc642422414@nixpkgs.nixlore.dev>
In-Reply-To: <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r642422414
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clifm/default.nix b/pkgs/applications/misc/clifm/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://github.com/leo-arch/clifm";
> +    description =
> +      "CliFM is a CLI-based, shell-like, and non-curses terminal file manager written in C: simple, fast, extensible, and lightweight as hell";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.unix;
    maintainers = with maintainers; [ vonfry ];
```
Someone needs to be the maintainer, doesn't have to be you - if you can convince someone else to maintain it.
