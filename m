From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 0.12.0 -> 1.0.1
Date: Sun, 02 Apr 2023 14:26:18 +0000
Message-ID: <224319.c1493351689@nixpkgs.nixlore.dev>
In-Reply-To: <224319@nixpkgs.nixlore.dev>
References: <224319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224319#issuecomment-1493351689
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is too hard to package the new version under macOS due to changes with electron-builder. I will investigate into this when I have time.

We also have to patch the source code to disable things like auto-update, auto installation of podman-compose, etc.
