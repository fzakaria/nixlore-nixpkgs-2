From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 17:35:38 +0000
Message-ID: <120577.c826360343@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#issuecomment-826360343
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh It has to be subjective. I've not seen a definition. I think the line is based upon the amount of applications that require this feature at runtime. Right now that's `mpv` and `obs-studio`. I can't think of any other feature that is in `ffmpeg-full` that `obs-studio` or `mpv` require, so enabling it in `ffmpeg` makes sense, I have only discovered this one missing feature that they need at runtime, though maybe there are other things that someone could point out. Using `ffmpeg-full` in `mpv` and `obs-studio` would increase their closure size more than necessary, whereas enabling srt in `ffmpeg` would keep it slim.
