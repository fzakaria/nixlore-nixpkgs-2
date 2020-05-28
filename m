From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: replace radare2+jq with readelf+awk+sha256sum
Date: Thu, 28 May 2020 20:05:07 +0000
Message-ID: <89122.c635568533@nixpkgs.nixlore.dev>
In-Reply-To: <89122@nixpkgs.nixlore.dev>
References: <89122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89122#issuecomment-635568533
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why that would happen, since it looks like binutils is in the path for the appimage-exec.sh. 

Is the issue fixed when you replace `binutils` with `binutils-unwrapped` in the `default.nix`?
