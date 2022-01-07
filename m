From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Fri, 07 Jan 2022 10:09:11 +0000
Message-ID: <153247.c1007287405@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1007287405
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there a specific combination of media playback that reliably reproduces the crash to verify that the update does solve it? Vivaldi seems to automatically update ffmpeg, storing a compatible version in the user's home directory.

For me, vivaldi reliably crashes on Zulip (eg, rust-lang.zulipchat.com) and has been for a while. With this patch, it doesn't crash anymore, so I finally can upgrade :) Thanks!
