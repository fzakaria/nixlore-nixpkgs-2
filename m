From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin: 79.0b7 -> 80.0b5
Date: Mon, 10 Aug 2020 11:06:53 +0000
Message-ID: <95023.r464136476@nixpkgs.nixlore.dev>
In-Reply-To: <95023@nixpkgs.nixlore.dev>
References: <95023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95023#pullrequestreview-464136476
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Forget the last review. I was accidentally building firefox-beta-bin from the stable branch, where `ffmpeg_4` and `libva` aren't part of the wrapper.

`[Child 27413: MediaPDecoder #2]: D/PlatformDecoderModule VA-API FFmpeg init successful` shows up in the log when building firefox from unstable with this pr.

I think all the wayland vaapi changes and this pr should be backported to 20.03 once this is merged.

Reviewed-by: samuelgrf <samuelgrf@users.noreply.github.com>
