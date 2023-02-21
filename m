From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2rtc: init at 1.5.0
Date: Tue, 21 Feb 2023 15:59:10 +0000
Message-ID: <216786.rc1113265070@nixpkgs.nixlore.dev>
In-Reply-To: <216786.patch.5ad9a631d652@nixpkgs.nixlore.dev>
References: <216786@nixpkgs.nixlore.dev> <216786.patch.5ad9a631d652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216786#discussion_r1113265070
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/go2rtc/default.nix b/pkgs/tools/video/go2rtc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false; # tests fail
> +
> +  meta = with lib; {
> +    description = "Ultimate camera streaming application with support RTSP, RTMP, HTTP-FLV, WebRTC, MSE, HLS, MJPEG, HomeKit, FFmpeg, etc.";
> +    homepage = "https://github.com/AlexxIT/go2rtc";
> +    changelog = "https://github.com/AlexxIT/go2rtc/releases/tag/v1.1.1";
> +    license = licenses.mit;
> +    maintaienrs = with maintainers; [ hexa ];

;P

```suggestion
    maintainers = with maintainers; [ hexa ];
```
