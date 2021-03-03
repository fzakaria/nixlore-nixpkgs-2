From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 03 Mar 2021 13:32:28 +0000
Message-ID: <91218.c789716251@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-789716251
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone's interested to test this: #114979 (but be aware that `chromium` takes **very** long to build and that you need to cherry-pick (at least) `9f38162b3033a57f114e7601df95f257e94eb002` if you test on `nixos-unstable`).
Switching to PipeWire 0.3 might help with this issue but it shouldn't magically fix those `GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface ...` errors.
