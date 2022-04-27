From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Wed, 27 Apr 2022 23:56:47 +0000
Message-ID: <170535.c1111588387@nixpkgs.nixlore.dev>
In-Reply-To: <170535@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#issuecomment-1111588387
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says about dbus during configure only if it can't find, so I think it found dbus. Can you replace NIX_LDFLAGS with `cmakeFlags = [ "-DALSOFT_DLOPEN=OFF" ];` so it actually would be able to use dbus/pipewire?
