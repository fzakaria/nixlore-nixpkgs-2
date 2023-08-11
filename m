From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Fri, 11 Aug 2023 18:53:57 +0000
Message-ID: <248200.c1675225944@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1675225944
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you have the `patchelf --add-needed` it should continue to work for Wayland, and if you remove the `rm` it should work for X11 (it seems to explicitly try to load the bundled library). If you can test that and it does actually work it is probably a good enough solution.
