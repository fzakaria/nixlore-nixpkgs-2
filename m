From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: support JACK and sndio audio backends
Date: Mon, 09 May 2022 23:42:01 +0000
Message-ID: <172002.c1121689948@nixpkgs.nixlore.dev>
In-Reply-To: <172002@nixpkgs.nixlore.dev>
References: <172002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172002#issuecomment-1121689948
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you post the output of `MOZ_LOG="cubeb:4" ./result/bin/firefox` after navigating to something that plays audio?

I went ahead and tested JACK and it seems to work fine for me using:
```
jackd -d alsa
```
![xwd-1652139377726745](https://user-images.githubusercontent.com/20214715/167515419-9b1777ed-355c-4ce6-a6eb-35739cac0914.png)

I am not familiar with how the PipeWire emulation of JACK works but actual JACK seems to function as intended.
