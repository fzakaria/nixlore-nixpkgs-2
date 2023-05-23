From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-cache: init at 2018-06-18
Date: Tue, 23 May 2023 14:52:33 +0000
Message-ID: <227295.rc1202482846@nixpkgs.nixlore.dev>
In-Reply-To: <227295.patch.d251d754dfa6@nixpkgs.nixlore.dev>
References: <227295@nixpkgs.nixlore.dev> <227295.patch.d251d754dfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227295#discussion_r1202482846
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cache/default.nix b/pkgs/applications/version-management/git-cache/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm555 git-cache $out/bin/git-cache
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Seb35/git-cache";
> +    license = lib.licenses.wtfpl;

```suggestion
    license = licenses.wtfpl;
```

We can access everything in `lib` do to the `with lib;` on line 20.
