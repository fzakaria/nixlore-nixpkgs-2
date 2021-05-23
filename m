From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: init at 20200726
Date: Sun, 23 May 2021 15:31:41 +0000
Message-ID: <121999.rc637563220@nixpkgs.nixlore.dev>
In-Reply-To: <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
References: <121999@nixpkgs.nixlore.dev> <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121999#discussion_r637563220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xjobs/default.nix b/pkgs/tools/misc/xjobs/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    install -m644 ${pname}.rc $out/etc/${pname}.rc
> +    installManPage ${pname}.1
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A program which reads job descriptions line by line and executes them in parallel";
> +    homepage = "http://www.maier-komor.de/xjobs.html";

```suggestion
    homepage = "https://www.maier-komor.de/xjobs.html";
```
