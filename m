From: "k4leg" <k4leg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Sat, 31 Jul 2021 15:03:33 +0000
Message-ID: <130824.c890361485@nixpkgs.nixlore.dev>
In-Reply-To: <130824@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#issuecomment-890361485
X-GitHub-Login: k4leg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkexfatfs` can't be found at the runtime by `ventoy` if it is not in PATH
> And installation still proceeds as usual, only that end result is unusable laughing

`mkexfatfs` is in the `exfat` package and added to `buildInputs`. Something is wrong?
