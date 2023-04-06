From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexo: init at 7.0.0
Date: Thu, 06 Apr 2023 07:22:36 +0000
Message-ID: <224768.rc1159383703@nixpkgs.nixlore.dev>
In-Reply-To: <224768.patch.7c9a60d1a8f6@nixpkgs.nixlore.dev>
References: <224768@nixpkgs.nixlore.dev> <224768.patch.7c9a60d1a8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224768#discussion_r1159383703
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hexo/default.nix b/pkgs/applications/misc/hexo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -r bin/ $out/
> +    cp -r node_modules/ $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast, simple & powerful blog framework, powered by Node.js.";

```suggestion
    description = "A fast, simple and powerful blog framework, powered by Node.js";
```
The description should not end with a period, see
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
