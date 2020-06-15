From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please, update `nixos-unstable` channel, if it is possible - more frequently, so contributors can test and contribute
Date: Mon, 15 Jun 2020 12:41:46 +0000
Message-ID: <90384.c644110892@nixpkgs.nixlore.dev>
In-Reply-To: <90384@nixpkgs.nixlore.dev>
References: <90384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-644110892
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why close a report when the topic of the Report was not addressed in any way, shape, or form?

---

`nixos-unstable` was last updated 8 days ago, and it was broken for me. I am monitoring for PR to arrive in the update from June 3. And indeed https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-643812722, I could not update for several months, but I receded stating the fact in favor to be respectful and polite and a good citizen.

---

Why not to release the "stable" build that passed CI checks and adhere to the official way of releasing `nixos-unstable`? But instead, favor newer broken CI builds and close the Report of contributor on the ground that self upstream CI builds are broken, while this Report tries to address that, and points that there was a checkout that allows releasing `nixos-unstable`.

---

Isn't the Hydra CI builds advance every 3-4 hours. If we to close the Reports on that ground as in https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-643833802 - we can close all Reports then, since all channels advanced since Reports were open.

Seems like the week is a pretty reasonable timespan to try to make at least one release of `nixos-unstable`. Isn't `{nixpkgs,nixos}-unstable` are channels where the active community lives.

Isn't it is possible to make a checkout of the working build into `nixos-channels` for `nixos-unstable`. Isn't the definition of the `nixos-unstable` is it is a checkout of `nixpkgs-unstable` that passed a determined bunch of CI tests for it to be promoted to `nixos-unstable`.

Have I missed some logic?

---

I know Hydra is always busy, but isn't a half of active community lives on the `nixos-unstable`? And isn't the definition of active community that it should follow the active development to be able to test everything and contribute?

Seems like not releasing `nixos-unstable` only results in less testing and so more bugs and broken builds accumulate and maintainers would need to work much more forming stable release, because `nixos-unstable` were not frequent and so the community was put frozen and so could not follow the process, test, debug, cooperate and maintain the ecosystem.
