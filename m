From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 09:34:54 +0000
Message-ID: <115121.rc588156461@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587945754@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587945754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588156461
X-GitHub-Login: mitchmindtree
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

I'm unsure which is which to be honest!

Here's the xjadeo license:

https://github.com/x42/xjadeo/blob/master/COPYING

and here's the harvid one:

https://github.com/x42/harvid/blob/master/COPYING

any advice on which to use and I'll make the change.

Ardour currently has `gpl2`, and seeing as it is by the same group of authors and those COPYING pages were also GPL2 I thought I'd copy suit, but I understand it's better to be more specific when possible.
