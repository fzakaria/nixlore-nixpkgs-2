From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Sat, 06 Mar 2021 20:06:38 +0000
Message-ID: <115121.rc588924982@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587945754@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587945754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588924982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    longDescription = ''
> +      Xjadeo is a software video player that displays a video-clip in sync with
> +      an external time source (MTC, LTC, JACK-transport). Xjadeo is useful in
> +      soundtrack composition, video monitoring or any task that requires to
> +      synchronizing movie frames with external events.
> +    '';
> +    homepage = "http://xjadeo.sf.net";
> +    license = licenses.gpl2;

It is plus for both https://github.com/x42/xjadeo/blob/master/src/xjadeo/main.c#L8 https://github.com/x42/harvid/blob/master/src/harvid.c#L8
