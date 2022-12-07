From: "nash-pillai" <nash-pillai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Downloaded file [runtime.tar.gz] looks corrupted.
Date: Wed, 07 Dec 2022 22:01:07 +0000
Message-ID: <204786.c1341649318@nixpkgs.nixlore.dev>
In-Reply-To: <204786@nixpkgs.nixlore.dev>
References: <204786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204786#issuecomment-1341649318
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this by [manually downloading the runtime](https://github.com/bottlesdevs/runtime/releases/download/0.6/runtime.tar.gz) and extracting it into `$HOME/.data/bottles/runtimes/`

To be clear, inside the `runtimes` folder there should be a `runtime` folder, inside which are `lib`, `lib32`, `manifest.yml`, etc.
