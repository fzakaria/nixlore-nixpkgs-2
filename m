From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mimic (Mycroft's TTS engine)
Date: Mon, 13 Sep 2021 20:21:35 +0000
Message-ID: <137373.c918545803@nixpkgs.nixlore.dev>
In-Reply-To: <137373@nixpkgs.nixlore.dev>
References: <137373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137373#issuecomment-918545803
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run nixpkgs.mimic -c mimic -t "It just works"
```
works perfectly on NixOS 21.05. Can you elaborate more about your sound setup? 

While geared toward NixOS, this thread might give useful information to debug further:
https://discourse.nixos.org/t/cant-get-alsa-nixos-working/644/4
Also try running ALSA tools or CLI audio applications natively from Debian and via `nix run` to observe any differences in behaviour.
