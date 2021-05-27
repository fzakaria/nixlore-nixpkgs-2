From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: init at 0.4
Date: Thu, 27 May 2021 17:42:21 +0000
Message-ID: <124600.rc640836791@nixpkgs.nixlore.dev>
In-Reply-To: <124600.patch.e3f67ccdc065@nixpkgs.nixlore.dev>
References: <124600@nixpkgs.nixlore.dev> <124600.patch.e3f67ccdc065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124600#discussion_r640836791
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  mesonFlags = [
> +    "-Dsystemd=true"
> +    "-Dsample_config=false"
> +    "-Ddebug_tool=false"
> +  ];
> +
> +  meta = with lib; {
> +    description = " Userspace daemon for Intel Precise Touch & Stylus";

```suggestion
    description = "Userspace daemon for Intel Precise Touch & Stylus";
```
