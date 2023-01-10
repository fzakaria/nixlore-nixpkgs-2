From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ffmpeg-full can't start anymore: undefined symbol: pw_stream_get_time_n
Date: Tue, 10 Jan 2023 20:16:21 +0000
Message-ID: <210092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210092
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I realize that my system can't run recent `ffmpeg-full` (but `ffmpeg` works fine):
```
$ nix shell github:NixOs/nixpkgs/9ef15e7bb0428d8795d1c0c81ac047b6617b21d8#ffmpeg-full
$ ffmpeg
ffmpeg: symbol lookup error: /nix/store/70y32s7xrkzvpf840rfvx9pg54xqzqii-openal-soft-1.22.2/lib/libopenal.so.1: undefined symbol: pw_stream_get_time_n
```
My main system is running on 1ffba9f2f68 (but ffmpeg-full is taken from 9ef15e7bb04), and I have pipewire enabled.

### Steps To Reproduce
See above.

### Notify maintainers

@codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210092
