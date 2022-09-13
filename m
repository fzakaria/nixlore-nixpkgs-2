From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Tue, 13 Sep 2022 10:49:18 +0000
Message-ID: <188187.c1245235284@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1245235284
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So adding pulse to the build inputs of it "should" fix it.

> @leiserfg yea, that fixed it. Also had to wrap the executable to add pulseaudio to the library path.

Yup, works for me [too](https://github.com/zaethan/CemuFlake/commit/8e70074882e563ca8fb0ecd9daf6968dbd0038f1). One also has to remember to select cubeb as output **and** set the TV output to one the devices. I thought it didn't work at first.
