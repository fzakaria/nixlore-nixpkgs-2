From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Mon, 26 Apr 2021 09:24:40 +0000
Message-ID: <107599.rc620123317@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r620123317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +    addAutoPatchelfSearchPath "$out/lib"
> +  '';
> +
> +  dontBuild = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
