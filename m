From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Sat, 06 Nov 2021 12:56:08 +0000
Message-ID: <144704.c962447734@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-962447734
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Could you please check `launchctl limit maxfiles` on 12.1 beta? Did they change the default again? For me `nix-build -A vimPlugins.LanguageClient-neovim '<nixpkgs>'` keeps failing at different points with the same SIGABT message.
