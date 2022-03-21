From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 01:03:51 +0000
Message-ID: <160097.c1073395414@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1073395414
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-full `pulseaudio` does build successfully though. Thus the build failure is a result of one of the `x11Support, 
    jackaudioSupport, airtunesSupport, bluetoothSupport, remoteControlSupport, zeroconfSupport` flags. Without any investigation, my bet is on `x11Support`.
