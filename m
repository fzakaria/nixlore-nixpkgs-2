From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mm: 2016.11.04 -> 2020.11.17
Date: Tue, 17 Nov 2020 14:46:06 +0000
Message-ID: <104055.rc525209903@nixpkgs.nixlore.dev>
In-Reply-To: <104055.rc525209201@nixpkgs.nixlore.dev>
References: <104055@nixpkgs.nixlore.dev> <104055.rc525209201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104055#discussion_r525209903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mm/default.nix b/pkgs/applications/networking/instant-messengers/mm/default.nix
> @@ -1,21 +1,20 @@
> [...]
>  
> +  vendorSha256 = "sha256-zJJ9PzQShv2iRNyCg1XVscbwjV9ZtMIojJDtXXm3rVM=";
> +
>    meta = {
>      description = "A file system based matrix client";
> -    homepage = "https://gitlab.com/meutraa/mm";
> +    homepage = "https://git.lost.host/meutraa/mm";
>      license = stdenv.lib.licenses.isc;

```suggestion
    license = licenses.isc;
```

together with:

```
meta = with stdenv.lib; {
```
