From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Thu, 02 Nov 2023 13:37:41 +0000
Message-ID: <246509.c1790748978@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1790748978
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does start if I force `Xwayland` with `env -u WAYLAND_DISPLAY code .`.

I can confirm. The libcurl errors are probably a red herring.
The crash is Wayland related as it works fine in X. 

PS: I don't have the libcurl erros in `--verbose` log in Xwayland. So maybe it's still related. But why would http things happen in a Wayland specific code path?
