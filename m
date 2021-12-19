From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-91-unwrapped: 91.4.0esr -> 91.4.1esr
Date: Sun, 19 Dec 2021 08:22:01 +0000
Message-ID: <151009.c997349031@nixpkgs.nixlore.dev>
In-Reply-To: <151009@nixpkgs.nixlore.dev>
References: <151009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151009#issuecomment-997349031
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not play audio of YouTube videos:

``` 
[Child 279950, MediaDecoderStateMachine #1] WARNING: 7f95c40067c0 OpenCubeb() failed to init cubeb: file /build/firefox-91.4.1/dom/media/AudioStream.cpp:324
[Child 279950, MediaDecoderStateMachine #1] WARNING: Decoder=56468cc5e020 [OnMediaSinkAudioError]: file /build/firefox-91.4.1/dom/media/MediaDecoderStateMachine.cpp:4001
```

I can play it with 95.0.1.
