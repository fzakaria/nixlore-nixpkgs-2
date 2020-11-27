From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitter: 4.1.0 -> 5.0.1
Date: Fri, 27 Nov 2020 10:06:53 +0000
Message-ID: <96292.rc531501569@nixpkgs.nixlore.dev>
In-Reply-To: <96292.patch.00afc85506c3@nixpkgs.nixlore.dev>
References: <96292@nixpkgs.nixlore.dev> <96292.patch.00afc85506c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96292#discussion_r531501569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gitter/default.nix b/pkgs/applications/networking/instant-messengers/gitter/default.nix
> @@ -1,32 +1,64 @@
> [...]
>    src = fetchurl {
>      url = "https://update.gitter.im/linux64/${pname}_${version}_amd64.deb";
> -    sha256 = "1gny9i2pywvczzrs93k8krqn6hwm6c2zg8yr3xmjqs3p88817wbi";
> +    sha256 = "1ps9akylqrril4902r8mi0mprm0hb5wra51ry6c1rb5xz5nrzgh1";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper dpkg ];
> +  nativeBuildInputs = [ makeWrapper dpkg];

```suggestion
  nativeBuildInputs = [ makeWrapper dpkg ];
```
