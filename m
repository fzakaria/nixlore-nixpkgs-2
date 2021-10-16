From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Sat, 16 Oct 2021 20:38:44 +0000
Message-ID: <141803.c945004411@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-945004411
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

potential future work as well:

- `addOpenGLRunpath` -> `addGPURunpath`
  - Until 21.11 EOL, have it add both `/run/opengl-driver/` and `/run/gpu-driver/`, to avoid system vs package invariance
