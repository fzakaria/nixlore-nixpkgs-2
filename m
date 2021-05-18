From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 10:50:25 +0000
Message-ID: <123426.rc634264478@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634264478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  '';
> +
> +  dontStrip = true;
> +  dontPatchELF = true;
> +
> +  meta = {
> +    description = "Brother brscan5 sane backend driver";
> +    homepage = "http://www.brother.com";

```suggestion
    homepage = "https://www.brother.com";
```
