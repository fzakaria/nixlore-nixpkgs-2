From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolbybcsoftwaredecode: init at april-2018
Date: Thu, 10 Nov 2022 16:07:16 +0000
Message-ID: <196982.rc1019337081@nixpkgs.nixlore.dev>
In-Reply-To: <196982.patch.d5d3e334ad39@nixpkgs.nixlore.dev>
References: <196982@nixpkgs.nixlore.dev> <196982.patch.d5d3e334ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196982#discussion_r1019337081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix b/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    homepage = "https://sourceforge.net/projects/dolbybcsoftwaredecode/";
> +
> +    # Project is has source code available, but has no explicit license.
> +    # I asked upstream to assign a license, so maybe this can be free
> +    # in the future, but for now let's play it safe and make it unfree.
> +    license = lib.licenses.unfree;
> +

```suggestion
    homepage = "https://sourceforge.net/projects/dolbybcsoftwaredecode/";
    # Project is has source code available, but has no explicit license.
    # I asked upstream to assign a license.
    license = lib.licenses.unfree;
```
can you link that issue?
