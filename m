From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Thu, 10 Aug 2023 19:34:20 +0000
Message-ID: <248105.rc1290595517@nixpkgs.nixlore.dev>
In-Reply-To: <248105.patch.2390eff9dc91@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.patch.2390eff9dc91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1290595517
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-good
> +    gst-plugins-bad
> +    gst-plugins-ugly
> +    gst-libav
> +  ]);
> +  meta = with lib; {

```suggestion
  ]);

  meta = with lib; {
```
