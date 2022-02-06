From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Sun, 06 Feb 2022 19:12:04 +0000
Message-ID: <158280.c1030895049@nixpkgs.nixlore.dev>
In-Reply-To: <158280@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#issuecomment-1030895049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `bad` depends on both the old and new `w-a-p`:

```
ext/webrtcdsp/meson.build:7:0: ERROR: Dependency "webrtc-audio-processing" not found, tried pkgconfig
ext/isac/meson.build:1:0: ERROR: Dependency "webrtc-audio-coding-1" not found, tried pkgconfig
```

That will be fun.
