From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add vulkan and glslang features
Date: Wed, 19 May 2021 13:09:38 +0000
Message-ID: <120482.c844091075@nixpkgs.nixlore.dev>
In-Reply-To: <120482@nixpkgs.nixlore.dev>
References: <120482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120482#issuecomment-844091075
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`(enableFeature (glslang != null) "libglslang")` should avoid this particular error so I assume that the `libglslang` build might be broken on Darwin (in a way where the build succeeds but the headers won't be properly installed or something like that).

I agree with @ronthecookie that a new issue makes more sense (better visibility (e.g. I cannot handle any Darwin issues due to the lack of access to a Darwin system) and you can still link to this PR).
