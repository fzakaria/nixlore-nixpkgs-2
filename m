From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbs: init at 1.0.0
Date: Tue, 05 Sep 2023 12:41:14 +0000
Message-ID: <253403.rc1315839785@nixpkgs.nixlore.dev>
In-Reply-To: <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
References: <253403@nixpkgs.nixlore.dev> <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253403#discussion_r1315839785
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sbs/default.nix b/pkgs/tools/X11/sbs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +    make ${pname}
> +    mv ${pname} $out/bin/.
> +  '';
> +
> +  meta = with lib; {
> +    description = "simple background setter with 200 lines of code";

```suggestion
    description = "Simple background setter with 200 lines of code";
```
