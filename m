From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 03 Oct 2024 06:29:20 +0000
Message-ID: <249364.c2390625956@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2390625956
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Espanso works for me under Wayland with integrated GPUs from Intel or AMD (didn't need `espanso-fix`) under KDE Plasma 6 on unstable nixpkgs.
> 
> With an NVIDIA GPU it panics with:
> 
> ```
> [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
> ```
> 
> `espanso-fix` didn't help with my NVIDIA problem.

@pbek Hmm, strange that the GPU seems to make a difference here. My laptop (Dell Latitude 7440) comes with an integrated Intel GPU and does experience the Wayland problems described in this thread. Are you sure there is no other difference between the systems that could cause the problems? Or maybe there is even a problem with the GPU detection in general on the NVIDIA system? What does `espanso log` show on both systems?
