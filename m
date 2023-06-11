From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: fix optix denoiser
Date: Sun, 11 Jun 2023 10:42:51 +0000
Message-ID: <236122.c1586110852@nixpkgs.nixlore.dev>
In-Reply-To: <236122@nixpkgs.nixlore.dev>
References: <236122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236122#issuecomment-1586110852
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @dmayle may you test this again?

The only thing this PR changes is the `nvoptix.bin` load path. @dmayle tested the cuda and optix functionality, but not the denoiser that is fixed by this change.
