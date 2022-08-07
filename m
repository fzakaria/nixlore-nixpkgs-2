From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: 0.3.1 -> 0.4.1
Date: Sun, 07 Aug 2022 13:13:01 +0000
Message-ID: <183496.c1207406113@nixpkgs.nixlore.dev>
In-Reply-To: <183496@nixpkgs.nixlore.dev>
References: <183496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183496#issuecomment-1207406113
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR compiles successful, 0.4.1 suffers from [a bug](https://github.com/librespot-org/librespot/pull/1026):
```
[2022-08-07T13:11:16Z ERROR librespot_core::channel] channel error: 2 1
[2022-08-07T13:11:16Z ERROR librespot_playback::player] Unable to load encrypted file: ChannelError
```
Version 0.4.2 works fine:
```
[2022-08-07T13:05:53Z INFO  librespot_playback::player] Loading <Pillowtalk - Bedroom Mix> with Spotify URI <spotify:track:1Zpn6H6yCxUxecqU8EtxwE>
[2022-08-07T13:05:54Z INFO  librespot_playback::player] <Pillowtalk - Bedroom Mix> (346238 ms) loaded
```
