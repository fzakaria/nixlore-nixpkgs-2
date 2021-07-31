From: "k4leg" <k4leg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Sat, 31 Jul 2021 18:17:58 +0000
Message-ID: <130824.c890385809@nixpkgs.nixlore.dev>
In-Reply-To: <130824@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#issuecomment-890385809
X-GitHub-Login: k4leg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `mkexfatfs` is in the `e2fsprogs` package and added to `buildInputs`. Something is wrong?
> 
> Yeah that's not enough, it will be available in the PATH only during "build", script needs somehow to be patched with absolute path to actually use it at the runtime.

Thanks for review. I thought that the packages that are in `buildInputs` are added to the `PATH` variable. So far I have not found any way other than `makeWrapper`.
