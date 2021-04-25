From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add vulkan and glslang features
Date: Sun, 25 Apr 2021 12:41:39 +0000
Message-ID: <120482.c826318059@nixpkgs.nixlore.dev>
In-Reply-To: <120482@nixpkgs.nixlore.dev>
References: <120482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120482#issuecomment-826318059
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would've hoped there was more upstream documentation on those two features but I assume they simply enable some performance optimizations (GPU acceleration) - not sure if only via additional CLI flags or by default, if supported.

@primeos They might also do that (I don't know) but my reason is the [scale_vulkan](https://github.com/FFmpeg/FFmpeg/blob/master/libavfilter/vf_scale_vulkan.c) filter and friends. (which [require both flags](https://bugs.gentoo.org/750260) as I mentioned in the original commit message)
