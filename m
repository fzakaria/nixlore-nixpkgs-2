From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Mon, 15 Nov 2021 03:03:18 +0000
Message-ID: <145778.rc748976065@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748976065
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,85 @@
> [...]
>      mkdir $out
> -    cp -dpR build/linux/work $out/${pname}
> -
> +    cp -dpr build/linux/work $out/${pname}
>      rmdir $out/${pname}/java
> -    ln -s ${jdk} $out/${pname}/java
> -
> +    ln -s ${jdk11} $out/${pname}/java

Install all the files to `$out/share/processing`
