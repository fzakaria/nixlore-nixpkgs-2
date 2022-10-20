From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Thu, 20 Oct 2022 09:47:37 +0000
Message-ID: <196817.c1285244267@nixpkgs.nixlore.dev>
In-Reply-To: <196817@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#issuecomment-1285244267
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `libyaml` is already part of `pyyaml`.
- `libusb` you can see that it's added to `steam-run`.
- `ffmpeg` is already part of `steam-run`.

The remaining ones are:
- I'm not really sure that `faudio` is needed, since it's installed as a Wine dependency by itself? Looking at the issues, it seems that one of the apps that require `faudio` is Ubisoft Connect, which seems to work fine.
- Isn't `openldap` a module that needs to be enabled? Also, can't find anything searching through the issues.
