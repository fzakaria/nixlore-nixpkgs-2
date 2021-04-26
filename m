From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: use ffmpeg instead of ffmpeg_3
Date: Mon, 26 Apr 2021 07:34:51 +0000
Message-ID: <120653.r644347632@nixpkgs.nixlore.dev>
In-Reply-To: <120653@nixpkgs.nixlore.dev>
References: <120653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120653#pullrequestreview-644347632
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Using https://senkorasic.com/testmedia/ with `pulseaudioSupport` enabled:

- WEBM (24fps, VP9+Opus, 1280x720): video + audio works
- MP4 (24fps, H.264+AAC, 1280x720): video + audio works
- HEVC (24fps, H.265+AAC, 1920x1080): audio only (as [expected](https://caniuse.com/hevc))

Disabling `pulseaudioSupport` did not affect video playback.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
