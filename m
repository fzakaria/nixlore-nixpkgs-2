From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Wed, 02 Oct 2024 08:00:00 +0000
Message-ID: <249364.c2387856189@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2387856189
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Espanso works for me under Wayland with integrated GPUs from Intel or AMD (didn't need `espanso-fix`) under KDE Plasma 6 on unstable nixpkgs.

With an NVIDIA GPU it panics with:

    [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42

`espanso-fix` didn't help with my NVIDIA problem.
