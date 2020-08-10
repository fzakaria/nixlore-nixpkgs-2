From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin: 79.0b7 -> 80.0b5
Date: Mon, 10 Aug 2020 10:33:50 +0000
Message-ID: <95023.c671280175@nixpkgs.nixlore.dev>
In-Reply-To: <95023@nixpkgs.nixlore.dev>
References: <95023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95023#issuecomment-671280175
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libva` and `mesa` are in the path already thanks to the changes for VAAPI on wayland and it works with `ffmpeg_3` on my machine. Does it work if you `s/ffmpeg_3/ffmpeg/g`?

Firefox quite a bit of setup to actually use VAAPI, have you verified that your profile works on wayland?  
What's the output of `MOZ_LOG="PlatformDecoderModule:3" MOZ_X11_EGL=1 firefox` when you open a video?
