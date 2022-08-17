From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Wed, 17 Aug 2022 21:22:54 +0000
Message-ID: <186692.c1218503146@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1218503146
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @leiserfg this is on a NixOS system. The entire NixOS configuration can be found here. https://github.com/goatchurchprime/nixcfg
> 
> NixOS 22.05's Godot, as well as NixOS Unstable's `godot` package both work fine. The error only occurs with this PR.

Very rare, I don't think it's the packaging, as I (and neither the other PR) didn't add any alsa related change, also the audio works fine for me so I can't debug it. Enabling the pulseaudio should fix it (no idea why it's not the default but I don't think I should change it ).
