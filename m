From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Thu, 17 Dec 2020 09:18:00 +0000
Message-ID: <107017.c747315570@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-747315570
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> derivation '/nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv' may not be deterministic: output '/nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6' differs

This is kind of expected, I don’t expect the build of a large project to be reproducible down to the bit (there may be build timestamps in there, etc.).

> A bit scary to be honest...

Indeed, this is weird. I don’t know that much about nix, maybe a starting point would be to look for difference between the .drv files of the cached amdvlk and the one you got before?
