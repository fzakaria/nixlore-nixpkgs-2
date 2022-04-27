From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Wed, 27 Apr 2022 02:50:37 +0000
Message-ID: <96321.c1110475710@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-1110475710
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thesola10 I checked actually and `ffmpeg` is not installed globally, @kevincox's comment is relevant to me, even with `services.jellyfin` being enabled.
The path `/run/current-system/sw/bin/ffmpeg` returns `no such file or directory`.
```bash
> which ffmpeg
/home/user/.nix-profile/ffmpeg
``` 
Or am I missing something very dumb ?
