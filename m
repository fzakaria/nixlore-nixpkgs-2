From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDRangel is missing 2 decoders
Date: Sun, 04 Dec 2022 21:35:17 +0000
Message-ID: <202721.c1336523032@nixpkgs.nixlore.dev>
In-Reply-To: <202721@nixpkgs.nixlore.dev>
References: <202721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202721#issuecomment-1336523032
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @QuantMint sorry for the late reply, so it seems these are sdr angel plugins and should be enabled at compile time with a cmake flag or environement variable, see the following cmakefile: https://github.com/f4exb/sdrangel/blob/master/plugins/CMakeLists.txt

i think it shouldn't be too much work to enable those flags on the existing .nix
you may even be able to do it with a simple package override ! :)
if you want to learn nix this could prove a good exercise !

otherwise i may do it in the following 6 months when i get back on nixos.

here you can find the DAB demodulator so you have an idea what directory to include : https://github.com/f4exb/sdrangel/blob/master/plugins/channelrx/demoddab/readme.md
