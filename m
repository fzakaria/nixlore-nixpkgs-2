From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sun, 05 Jun 2022 21:27:10 +0000
Message-ID: <176464.rc889738902@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889738902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,20 +1,37 @@
> [...]
> +  preCheck = ''
> +    patchShebangs --build testsuite
> +  '';
>  
>    meta = {
> -    homepage = "https://people.redhat.com/jakub/prelink/";
> +    homepage = "https://wiki.yoctoproject.org/wiki/Cross-Prelink";
> +    #homepage = "https://people.redhat.com/jakub/prelink/";

Thats just the old download page

```suggestion
```
