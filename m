From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: 2.0.0b24 -> 2.0.0b28
Date: Sun, 06 Aug 2023 01:48:58 +0000
Message-ID: <246358.r1564044827@nixpkgs.nixlore.dev>
In-Reply-To: <246358@nixpkgs.nixlore.dev>
References: <246358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246358#pullrequestreview-1564044827
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, works

  See full test```
[nix-shell:~/.cache/nixpkgs-review/pr-246358]$ yutto -v
yutto 2.0.0-beta.28

[nix-shell:~/.cache/nixpkgs-review/pr-246358]$ yutto https://www.bilibili.com/video/BV1pN411h7eX/?spm_id_from=333.1007.tianma.3-1-7.click
 INFO  未提供 SESSDATA，无法下载会员专享剧集哟～
 投稿视频  《关于同事被丢在山上这件事》
 INFO  开始处理视频 《关于同事被丢在山上这件事》
 INFO  共包含以下 6 个视频流：
 INFO    0 [HEVC] [ 852x480 ] <480P 清晰 > #1
 INFO  * 1 [AVC ] [ 852x480 ] <480P 清晰 > #1
 INFO    2 [AV1 ] [ 852x480 ] <480P 清晰 > #1
 INFO    3 [HEVC] [ 640x360 ] <360P 流畅 > #1
 INFO    4 [AVC ] [ 640x360 ] <360P 流畅 > #1
 INFO    5 [AV1 ] [ 640x360 ] <360P 流畅 > #1
 INFO  共包含以下 3 个音频流：
 INFO  * 0 [MP4A] <320kbps >
 INFO    1 [MP4A] < 64kbps >
 INFO    2 [MP4A] <128kbps >
 弹幕  ASS 弹幕已生成
 INFO  开始下载……
 INFO  下载完成！                                                                      
 INFO  开始合并……                                                                    
 INFO  合并完成！

[nix-shell:~/.cache/nixpkgs-review/pr-246358]$ ll
total 9812
-rw-r--r-- 1 davidak users     456 Aug  6 03:43 build.nix
drwxr-xr-x 2 davidak users    4096 Aug  6 03:43 logs
drwxr-xr-x 8 davidak users    4096 Aug  6 03:43 nixpkgs
-rw-r--r-- 1 davidak users     244 Aug  6 03:43 report.json
-rw-r--r-- 1 davidak users     220 Aug  6 03:43 report.md
drwxr-xr-x 2 davidak users    4096 Aug  6 03:43 results
-rw-r--r-- 1 davidak users     456 Aug  6 03:44 shell.nix
-rw-r--r-- 1 davidak users   58798 Aug  6 03:45 《关于同事被丢在山上这件事》.ass
-rw-r--r-- 1 davidak users 9954385 Aug  6 03:45 《关于同事被丢在山上这件事》.mp4

  ```

Reviewed-by: davidak <davidak@users.noreply.github.com>
