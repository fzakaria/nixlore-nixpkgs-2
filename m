From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 18:48:57 +0000
Message-ID: <209669.rc1064186498@nixpkgs.nixlore.dev>
In-Reply-To: <209669.patch.113aa0602350@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev> <209669.patch.113aa0602350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#discussion_r1064186498
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +  buildInputs = [
> +    zlib
> +    potrace
> +    ffmpeg
> +    # gst_all_1.gst-libav # Note that since gst-libav-1.6, libav is actually ffmpeg

```suggestion
    # Upstream asks for libav dependency, which is fulfilled by ffmpeg
    ffmpeg
```
(Or a more aptly worded comment)
