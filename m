From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Tue, 03 Jan 2023 17:00:52 +0000
Message-ID: <207812.rc1060779098@nixpkgs.nixlore.dev>
In-Reply-To: <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1060779098
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    homepage = "https://www.syntevo.com/deepgit";
> +    changelog = "https://www.syntevo.com/deepgit/changelog.txt";
> +    license = {
> +      fullName = "License Agreement";
> +      url = "${src}/license.html";
> +      free = false;
> +      redistributable = false;
> +    };

I don't see the point of encoding this in such detail.
```suggestion
    license = licenses.unfree;
```
