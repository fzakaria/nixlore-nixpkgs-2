From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Wed, 22 Dec 2021 16:13:57 +0000
Message-ID: <129425.c999696559@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-999696559
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>You are missing the default_config component.

Yes, I saw the [workaround](https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-876447265) you posted (thanks!). And https://nixos.wiki/wiki/Home_Assistant has roughly the same. But as I said, I wanted to try the default imperative config and started out with a minimal `services.home-assistant.enable = true` -- which is broken.

I think for this issue to be closed, we should either fix the default imperative configuration or inject a minimal working declarative config and forbid imperative config.
