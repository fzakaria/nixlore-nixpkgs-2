From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glsl-language-server: init at 0.3.7
Date: Thu, 07 Apr 2022 11:33:58 +0000
Message-ID: <166796.c1091625563@nixpkgs.nixlore.dev>
In-Reply-To: <166796@nixpkgs.nixlore.dev>
References: <166796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166796#issuecomment-1091625563
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my latest commit I replaced most of the libraries in `externals/` with packages from nixpkgs.
For `fmt`, `lohmann_json` & `glslang` this only uses the sources (e.g. `fmt.src`) and thus recompiles these libraries.
I'm not sure how to avoid this, or if it's even feasible. I'm not very familiar with the C ecosystem, including cmake. If anyone has an idea, please share or feel free to create a new PR.

Also, I wasn't able to package `mongoose` yet, so that's still using the git submodule for the moment.

I've also tested the language server's functionality now with `neovim` & `nvim-lspconfig`.
