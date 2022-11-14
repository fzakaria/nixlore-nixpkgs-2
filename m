From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: why is not compiled with release mesonFlags?
Date: Mon, 14 Nov 2022 08:51:48 +0000
Message-ID: <201058.c1313302477@nixpkgs.nixlore.dev>
In-Reply-To: <201058@nixpkgs.nixlore.dev>
References: <201058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201058#issuecomment-1313302477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our meson setup hook currently specifies "plain" optimization level: https://github.com/NixOS/nixpkgs/blob/69f8e94c46904a3194afcc8b232402287c7f91c9/pkgs/development/tools/build-managers/meson/setup-hook.sh#L19

This means `-O2` as this is what our compiler wrapper sets.

See also: https://mesonbuild.com/Builtin-options.html
