From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add vulkan and glslang features
Date: Sun, 25 Apr 2021 11:51:29 +0000
Message-ID: <120482.r644130153@nixpkgs.nixlore.dev>
In-Reply-To: <120482@nixpkgs.nixlore.dev>
References: <120482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120482#pullrequestreview-644130153
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not a FFmpeg maintainer but the diff LGTM and enabling those features for `ffmpeg-full` sounds like a good idea.

From `configure` (doesn't really help much :D):
```
  --enable-vulkan          enable Vulkan code [no]
  --enable-libglslang      enable GLSL->SPIRV compilation via libglslang [no]
```

I would've hoped there was more upstream documentation on those two features but I assume they simply enable some performance optimizations (GPU acceleration) - not sure if only via additional CLI flags or by default, if supported.

Reviewed-by: primeos <primeos@users.noreply.github.com>
