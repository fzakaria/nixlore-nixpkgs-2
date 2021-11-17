From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio 15.0
Date: Wed, 17 Nov 2021 19:06:50 +0000
Message-ID: <142546.c971887274@nixpkgs.nixlore.dev>
In-Reply-To: <142546@nixpkgs.nixlore.dev>
References: <142546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142546#issuecomment-971887274
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to upgrade it but hit a wall, I keep getting this error while building:

```
meson.build:676:0: ERROR: C shared or static library 'wrap' not found
```

The only thing remotely related to this error message was https://github.com/Genymobile/scrcpy/issues/1863

My efforts so far are here: https://github.com/kolaente/nixpkgs/blob/update/pulseaudio-15.0/pkgs/servers/pulseaudio/default.nix
