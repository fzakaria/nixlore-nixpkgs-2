From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Thu, 09 Sep 2021 12:01:49 +0000
Message-ID: <136998.rc705261275@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r705261275
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +        ${icon} \
> +        $out/share/icons/hicolor/"$size"x"$size"/apps/jdownloader.png
> +    done
> +  '';
> +
> +  # Some easy metadata, in case I forget.
> +  meta = with lib {
> +    homepage = "http://jdownloader.org/";

```suggestion
    homepage = "https://jdownloader.org";
```
