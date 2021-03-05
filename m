From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:55:54 +0000
Message-ID: <115121.rc587945897@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587945897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    description = "The X Jack Video Monitor";
> +    longDescription = ''
> +      Xjadeo is a software video player that displays a video-clip in sync with
> +      an external time source (MTC, LTC, JACK-transport). Xjadeo is useful in
> +      soundtrack composition, video monitoring or any task that requires to
> +      synchronizing movie frames with external events.
> +    '';
> +    homepage = "http://xjadeo.sf.net";

```suggestion
    homepage = "http://xjadeo.sourceforge.net/";
```
