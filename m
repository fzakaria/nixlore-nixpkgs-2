From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reenable working clfswm
Date: Tue, 12 Jan 2021 07:41:39 +0000
Message-ID: <109066.rc555567036@nixpkgs.nixlore.dev>
In-Reply-To: <109066.patch.02f9353c9051@nixpkgs.nixlore.dev>
References: <109066@nixpkgs.nixlore.dev> <109066.patch.02f9353c9051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109066#discussion_r555567036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/clfswm.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/clfswm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  description = ''CLFSWM: Fullscreen Window Manager'';
> +
> +  deps = [ args."clx" ];
> +
> +  src = fetchurl {
> +    url = ''http://beta.quicklisp.org/archive/clfswm/2016-12-04/clfswm-20161204-git.tgz'';
> +    sha256 = ''1jgz127721dgcv3qm1knc335gy04vzh9gl0hshp256rxi82cpp73'';

```suggestion
    url = "http://beta.quicklisp.org/archive/clfswm/2016-12-04/clfswm-20161204-git.tgz";
    sha256 = "1jgz127721dgcv3qm1knc335gy04vzh9gl0hshp256rxi82cpp73";
```

Can we reuse version here?
