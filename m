From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-bad: adds voaacenc support
Date: Sat, 20 Feb 2021 22:40:38 +0000
Message-ID: <113822.rc579718771@nixpkgs.nixlore.dev>
In-Reply-To: <113822.patch.c406d55e699a@nixpkgs.nixlore.dev>
References: <113822@nixpkgs.nixlore.dev> <113822.patch.c406d55e699a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113822#discussion_r579718771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vo-aacenc/default.nix b/pkgs/development/libraries/vo-aacenc/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.1.3";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/opencore-amr/fdk-aac/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-5Rp0d6NZ8Y33xPgtGV2rThTnQUy9SM95zBlfxEaFDzY=";
> +  };
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
