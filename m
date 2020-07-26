From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Sun, 26 Jul 2020 04:20:16 +0000
Message-ID: <89512.c663933846@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-663933846
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately in Chromium 84.0.4147.89, without `--force-device-scale-factor=1`, I still get blurriness and the same `devicePixelRatio`:

```
› window.devicePixelRatio
‹ 1.0026346445083618
```

I never got around to investigating from where this number comes.

As for `--force-device-scale-factor=1`, ultimately it was a Chromium developer by the username of "futhark" who [suggested that](https://bugs.chromium.org/p/chromium/issues/detail?id=1087109#c10).
