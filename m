From: "jevy" <jevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovide couldn't be launched by a desktop launcher in sway-wm
Date: Fri, 02 Jun 2023 10:42:10 +0000
Message-ID: <232030.c1573525242@nixpkgs.nixlore.dev>
In-Reply-To: <232030@nixpkgs.nixlore.dev>
References: <232030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232030#issuecomment-1573525242
X-GitHub-Login: jevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hunting around for similar issues. from: https://github.com/neovide/neovide/issues/1356, `env -u WAYLAND_DISPLAY neovide` seems to at least launch.
My env is sway with scaling
