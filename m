From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbcat: init at 0.5.1
Date: Wed, 23 Dec 2020 18:21:34 +0000
Message-ID: <107172.rc548112571@nixpkgs.nixlore.dev>
In-Reply-To: <107172.patch.bdedc49ba997@nixpkgs.nixlore.dev>
References: <107172@nixpkgs.nixlore.dev> <107172.patch.bdedc49ba997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107172#discussion_r548112571
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fbcat/default.nix b/pkgs/tools/misc/fbcat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -m755 fbcat $out/bin/
> +    install -m755 fbgrab $out/bin/
> +    install -d $out/share/man/man1
> +  '';
> +
> +  meta = {
> +    homepage = "http://jwilk.net/software/fbcat";
> +    description = "framebuffer grabber";

```suggestion
    description = "Framebuffer screenshot tool";
```
