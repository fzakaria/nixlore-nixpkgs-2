From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: speed up build and enable system ffmpeg, libjpeg, and zlib
Date: Tue, 13 Oct 2020 14:06:10 +0000
Message-ID: <100110.c707762789@nixpkgs.nixlore.dev>
In-Reply-To: <100110@nixpkgs.nixlore.dev>
References: <100110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100110#issuecomment-707762789
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos
Is wrapping lines a rule for Nixpkgs? I dislike wrapping lines since every terminal, visual text editor, and web browser that I am aware of will automatically wrap the line at the end of the window. See: https://lkml.org/lkml/2020/5/29/1038

I was planning to submit another pull request that additionally makes Chromium build with the system fontconfig, freetype, harfbuzz, icu, libdrm, libevent, libvpx, libxml, openh264, and re2. I don't expect there to be any issue right now since nixos-unstable has the latest version of all of those but [harfbuzz](https://github.com/NixOS/nixpkgs/pull/100198), [libvpx](https://github.com/NixOS/nixpkgs/pull/100210), and [libwebp](https://github.com/NixOS/nixpkgs/pull/100208) for which I submitted pull requests and [re2](https://github.com/NixOS/nixpkgs/pull/99647)  which someone just needs to merge. Other distros are able to handle using the system libraries using the latest versions; my main concern is with backporting the libraries, but if that is not possible they can just be selectively commented out.
