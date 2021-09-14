From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mimic (Mycroft's TTS engine)
Date: Tue, 14 Sep 2021 08:33:45 +0000
Message-ID: <137373.c918935397@nixpkgs.nixlore.dev>
In-Reply-To: <137373@nixpkgs.nixlore.dev>
References: <137373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137373#issuecomment-918935397
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems mimic just needs a proper wrapper:
```ALSA_PLUGIN_DIR=/nix/store/anvz12gs16zzfwcj42fnzkg70wj5v3kx-alsa-lib-1.2.4/lib/alsa-lib/ mimic -t "Hello World."``` should give you some output.
