From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE audio control tray icon is gone when using pipewire
Date: Wed, 07 Apr 2021 14:39:42 +0000
Message-ID: <117966.c814970108@nixpkgs.nixlore.dev>
In-Reply-To: <117966@nixpkgs.nixlore.dev>
References: <117966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117966#issuecomment-814970108
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `pavucontrol` doesn't work anymore after updating to current nixos-unstable 3d1a7716d7f1fccbd7d30ab3b2ed3db831f43bde. It shows "Establishing connection to PulseAudio. Please Wait..." forever, while `pipewire{,-pulse,-media-session}.service` are just running fine.
Not sure if it is caused by the pipewire version bump fbdb248e54c1d824788b39b2274ff55319d7a411
