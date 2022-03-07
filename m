From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Mon, 07 Mar 2022 01:39:13 +0000
Message-ID: <163066.c1060104606@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1060104606
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to apply the fix from #163060 with:
```
services.pipewire.wireplumber.package = (import (pkgs.fetchFromGitHub { owner = "K900"; repo = "nixpkgs"; rev = "57c7ee78b9bab82b036a232904f9161c5c4537cd"; sha256 = "sha256-CIk45MlAa8f9UdPD5DsqjiOT89ecFsxFpM40VHOLuAE="; }) { system = "x86_64-linux"; }).wireplumber;
```
but it didn't resolve the issue for me.
