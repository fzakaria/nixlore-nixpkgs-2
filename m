From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Mon, 30 Oct 2023 13:21:37 +0000
Message-ID: <237978.c1785186389@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1785186389
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance we could somehow confirm whether this is the same bug as:
- https://github.com/NixOS/nixpkgs/issues/263764
  (I suppose if someone can repro w/ `vscodium` instead of `vscode`, they should be able to get debuginfo for `electron_25` from nixpkgs and compare the crashes in both cases)

On my end, I've had to start running them both via e.g. `env WAYLAND_DISPLAY= code --disable-gpu`, so I'm worried all apps that eventually upgrade to Electron 25 will hit this *and* there might not be a fix for a while...

(**EDIT**: posted to https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1785184655 as well, apologies if that's confusing)
