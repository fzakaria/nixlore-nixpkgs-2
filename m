From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Thu, 01 Sep 2022 20:46:35 +0000
Message-ID: <186548.c1234763175@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#issuecomment-1234763175
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke obs-vkcapture's implicit layers; they're no longer installed to `/run/current-system/sw/share/vulkan/implicit_layer.d/`.

No, OBS does not provide these anymore, add obs-vkcapture directly to the package list.
