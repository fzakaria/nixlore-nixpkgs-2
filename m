From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-pi: init at 2.4.0
Date: Tue, 01 Jun 2021 17:38:30 +0000
Message-ID: <125238.rc643348948@nixpkgs.nixlore.dev>
In-Reply-To: <125238.patch.c48f92cb146e@nixpkgs.nixlore.dev>
References: <125238@nixpkgs.nixlore.dev> <125238.patch.c48f92cb146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125238#discussion_r643348948
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/i-pi \
> +      --set IPI_ROOT $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A universal force engine";

Maybe we can add 2 or 3 more key words to the description to give a little more context. e.g.:
```suggestion
    description = "A universal force engine for ab initio and force field inter atomic forces";
```
