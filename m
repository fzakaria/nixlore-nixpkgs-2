From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use ffmpeg_5
Date: Thu, 01 Sep 2022 23:09:33 +0000
Message-ID: <189360.c1234880516@nixpkgs.nixlore.dev>
In-Reply-To: <189360@nixpkgs.nixlore.dev>
References: <189360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189360#issuecomment-1234880516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On VCN 2.0 (NAVI10):

```
[RDD 2025558: MediaPDecoder #1]: D/PlatformDecoderModule FFVPX: Initialising VA-API FFmpeg decoder
[RDD 2025558: MediaPDecoder #1]: D/PlatformDecoderModule FFVPX:   Format av1 is not accelerated
[RDD 2025558: MediaPDecoder #1]: D/PlatformDecoderModule FFVPX: Initialising FFmpeg decoder
[RDD 2025558: MediaPDecoder #1]: D/PlatformDecoderModule FFVPX:   codec libdav1d : dav1d AV1 decoder by VideoLAN
```

AV1 hwdec support only in
- Intel: 11th gen (Tiger lake)
- AMD: VCN 3.0
