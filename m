From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Tue, 29 Mar 2022 20:59:41 +0000
Message-ID: <157061.c1082367758@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1082367758
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this did nothing for me

>[Child 131327: Main Thread]: D/PlatformDecoderModule FFMPEG: VA-API FFmpeg is disabled by platform

wayland/amdgpu

edit: scratch that, it appears firefox just always displays this? even if overridden by flags? I do get the vaapi initialisation text later, keeping this comment so people don't think like me it's not functioning while in fact it might be

edit2: actually, it doesn't look like it's actually accelerating anything with gpu decode, even if i see the initialisation text, needs further debugging work
