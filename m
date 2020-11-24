From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Tue, 24 Nov 2020 09:28:17 +0000
Message-ID: <101933.c732771218@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-732771218
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@energizah @cstich thanks for all the work on this! I'm still struggling to get `GLMakie` to build. I get the same `GLFWError (API_UNAVAILABLE): GLX: No GLXFBConfigs returned`. I have a Nvidia GPU, and am on NixOS 20.09. Appreciate any tips!

I've tried adding `addOpenGLRunpath` and have verified that `/run/opengl-driver/lib` appears in `julia> ENV["LD_LIBRARY_PATH"]`

cross ref: https://github.com/NixOS/nixpkgs/issues/80936 https://github.com/JuliaGL/GLFW.jl/issues/198
