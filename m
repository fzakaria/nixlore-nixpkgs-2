From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Tue, 19 Apr 2022 18:46:36 +0000
Message-ID: <167526.c1102973331@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1102973331
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g @anthr76 building chrome is an undertaking not to be embarked on lightly. you can install the chrome dev or beta channel package. On my up-to-date, flakes-enabled nixos-unstable:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#google-chrome-dev
(fetches google-chrome-unstable_102.0.4997.0-1_amd64.deb)
```

The issue seems fixed there. There are builds of chromium upstream here: https://www.chromium.org/getting-involved/dev-channel/#how-do-i-choose-which-channel-to-use (under **other**), but I'm not sure if there is a nix derivation for them.
