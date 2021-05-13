From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 4.3.2 -> 4.4
Date: Thu, 13 May 2021 19:09:00 +0000
Message-ID: <118990.c840771267@nixpkgs.nixlore.dev>
In-Reply-To: <118990@nixpkgs.nixlore.dev>
References: <118990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118990#issuecomment-840771267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It [won't build](https://hydra.nixos.org/build/142946557) on x86_64-darwin
```
libavcodec/videotoolboxenc.c:1036:29: error: use of undeclared identifier 'TARGET_CPU_ARM64'
    return TARGET_OS_OSX && TARGET_CPU_ARM64;
```

As a fallback, we might e.g. get 4.3 back just for darwin, even though it's not ideal.
