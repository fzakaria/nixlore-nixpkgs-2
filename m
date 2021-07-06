From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 12:45:11 +0000
Message-ID: <121711.rc664520776@nixpkgs.nixlore.dev>
In-Reply-To: <121711.rc664507434@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev> <121711.rc664507434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r664520776
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext-paths.patch b/pkgs/applications/graphics/inkscape/extensions/textext-paths.patch
> @@ -0,0 +1,13 @@
> +diff --git a/textext/base.py b/textext/base.py
> +index 48506ee..c28d0ba 100644
> +--- a/textext/base.py
> ++++ b/textext/base.py
> +@@ -125,6 +125,8 @@ class TexText(inkex.EffectExtension):
> +     def __init__(self):
> + 
> +         self.config = Settings("config.json")

I'm slightly on thin ice here, but indeed I'm pretty sure that's how it works. Added a comment.
