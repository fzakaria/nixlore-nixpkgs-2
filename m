From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unipicker: init at 767571c
Date: Wed, 24 Mar 2021 23:31:35 +0000
Message-ID: <117511.rc600941407@nixpkgs.nixlore.dev>
In-Reply-To: <117511.patch.60074da0deee@nixpkgs.nixlore.dev>
References: <117511@nixpkgs.nixlore.dev> <117511.patch.60074da0deee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117511#discussion_r600941407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/unipicker/default.nix b/pkgs/applications/misc/unipicker/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +   makeFlags = [
> +      "PREFIX=$(out)"
> +      "DESTDIR=$(out)"
> +   ];
> +
> +   meta = with lib; {
> +    description = "A CLI utility for searching unicode characeters by description and optionally copying them to clipboard.";

```suggestion
    description = "A CLI utility for searching unicode characeters by description and optionally copying them to clipboard";
```
