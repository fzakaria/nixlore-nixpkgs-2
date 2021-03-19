From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-modules-bt breaks pulseaudio
Date: Fri, 19 Mar 2021 20:21:37 +0000
Message-ID: <116956.c803100384@nixpkgs.nixlore.dev>
In-Reply-To: <116956@nixpkgs.nixlore.dev>
References: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956#issuecomment-803100384
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional info:
The logs when I start pulseaudio from the shell: https://gist.github.com/klautcomputing/137f23f1353d463aead5198d4b094220
The executable which I start from the shell is the same one as the one in the journal logs which doesn't want to start.
```
realpath `which pulseaudio `
/nix/store/lcgm9ib1y9vzz1aal6gji32x1gvmwj1d-pulseaudio-14.2/bin/pulseaudio
```
