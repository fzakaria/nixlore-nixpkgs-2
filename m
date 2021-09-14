From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigcxx: 2.10.6 -> 3.0.7
Date: Tue, 14 Sep 2021 21:17:40 +0000
Message-ID: <137479.c919519873@nixpkgs.nixlore.dev>
In-Reply-To: <137479@nixpkgs.nixlore.dev>
References: <137479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137479#issuecomment-919519873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here observing `cairomm` build failures in `staging`:

```
checking for CAIROMM... no
configure: error: Package requirements (cairo >= 1.10.0 sigc++-2.0 >= 2.5.1 cairo-ft cairo-pdf cairo-png cairo-ps cairo-svg cairo-xlib cairo-xlib-xrender) were not met:

No package 'sigc++-2.0' found
```
