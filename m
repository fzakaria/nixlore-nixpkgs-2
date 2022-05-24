From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 24 May 2022 17:40:31 +0000
Message-ID: <167234.rc880788181@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r880788181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,56 @@
> [...]
> +    # https://gramps-project.org/bugs/view.php?id=12577
> +    (fetchpatch {
> +      url = "https://github.com/gramps-project/gramps/pull/1347.patch";
> +      sha256 = "sha256-2riWB13Yl+tk9+Tuo0YDLoxY2Rc0xrJKfb+ZU7Puzxk=";
> +    })
> +    # more advanced resource detection that resolves existing error - remove next release
> +    (fetchpatch {
> +      url = "https://github.com/gramps-project/gramps/pull/1106.patch";

```suggestion
      url = "https://github.com/gramps-project/gramps/commit/3ca82e2ebcbdcd3d17de4b404435165074f9ebb8.patch";
```
