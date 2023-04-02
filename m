From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 0.12.0 -> 1.0.1
Date: Sun, 02 Apr 2023 10:12:06 +0000
Message-ID: <224319.c1493287876@nixpkgs.nixlore.dev>
In-Reply-To: <224319@nixpkgs.nixlore.dev>
References: <224319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224319#issuecomment-1493287876
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might have to [patch this](https://github.com/electron-userland/electron-builder/blob/ac9c33ce0ffec43ec6cb71053b2177a5b872cb48/packages/app-builder-lib/src/electron/electronMac.ts#L90) in electron-builder, because it doesn't work well with nix.
