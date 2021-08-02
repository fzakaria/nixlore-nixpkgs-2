From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emoji: 1.4.1 -> 1.4.2
Date: Mon, 02 Aug 2021 08:32:26 +0000
Message-ID: <132298.c890837410@nixpkgs.nixlore.dev>
In-Reply-To: <132298@nixpkgs.nixlore.dev>
References: <132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132298#issuecomment-890837410
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant and octoprint are already failing on master
```ShellSession
$ nix run nixpkgs#hydra-check octoprint
Build Status for nixpkgs.octoprint.x86_64-linux on unstable
✖ (Failed) OctoPrint-1.5.3 from 2021-08-01 - https://hydra.nixos.org/build/149346040

Last Builds:
✖ (Failed) OctoPrint-1.5.3 from 2021-07-30 - https://hydra.nixos.org/build/149015171
✖ (Failed) OctoPrint-1.5.3 from 2021-07-23 - https://hydra.nixos.org/build/148447632
✖ (Failed) OctoPrint-1.5.3 from 2021-07-22 - https://hydra.nixos.org/build/148284917
✖ (Failed) OctoPrint-1.5.3 from 2021-07-20 - https://hydra.nixos.org/build/148112617
✖ (Failed) OctoPrint-1.5.3 from 2021-07-15 - https://hydra.nixos.org/build/147792655
✖ (Failed) OctoPrint-1.5.3 from 2021-07-10 - https://hydra.nixos.org/build/147541856
✖ (Failed) OctoPrint-1.5.3 from 2021-07-09 - https://hydra.nixos.org/build/147465665
✖ (Failed) OctoPrint-1.5.3 from 2021-07-06 - https://hydra.nixos.org/build/147237616
✖ (Failed) OctoPrint-1.5.3 from 2021-07-04 - https://hydra.nixos.org/build/146996648
$ nix run nixpkgs#hydra-check home-assistant
Build Status for nixpkgs.home-assistant.x86_64-linux on unstable
✖ (Failed) homeassistant-2021.7.4 from 2021-08-01 - https://hydra.nixos.org/build/149346613

Last Builds:
✖ (Failed) homeassistant-2021.7.4 from 2021-07-31 - https://hydra.nixos.org/build/149337694
✖ (Dependency failed) homeassistant-2021.7.4 from 2021-07-29 - https://hydra.nixos.org/build/149029125
✔ homeassistant-2021.7.4 from 2021-07-28 - https://hydra.nixos.org/build/148768952
✔ homeassistant-2021.7.4 from 2021-07-27 - https://hydra.nixos.org/build/148761696
✔ homeassistant-2021.7.4 from 2021-07-26 - https://hydra.nixos.org/build/148658209
✔ homeassistant-2021.7.4 from 2021-07-25 - https://hydra.nixos.org/build/148628236
✔ homeassistant-2021.7.4 from 2021-07-24 - https://hydra.nixos.org/build/148490446
✔ homeassistant-2021.7.0 from 2021-07-24 - https://hydra.nixos.org/build/148447919
✖ (Cancelled) homeassistant-2021.6.6 from 2021-07-23 - https://hydra.nixos.org/build/148413737
```
