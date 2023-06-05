From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix build
Date: Mon, 05 Jun 2023 11:49:46 +0000
Message-ID: <235822.c1576640813@nixpkgs.nixlore.dev>
In-Reply-To: <235822@nixpkgs.nixlore.dev>
References: <235822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235822#issuecomment-1576640813
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this is short-lived, as we're about to merge `staging-next` #235556 which has ffmpeg-5.1.3, making `handbrake` fail again.
> 
> EDIT log: https://hydra.nixos.org/build/222801596/nixlog/3/tail

This is strange, the derivation pins the ffmpeg version so it shouldn't matter if the derivation for ffmpeg_5 itself is bumped.

Edit: unless the ffmpeg_5 derivation includes the same patches as this patched version.
