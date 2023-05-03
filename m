From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Wed, 03 May 2023 09:58:09 +0000
Message-ID: <220168.c1532753658@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1532753658
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, `kstart -v`, `konsole --help` and `dolphin --help` also crash.
`steam-run plasmashell -v` will hide the crash, just like `script -q -O /dev/null -c plasmashell\ -v` does.
If you look in KSystemlog or dmesg, you will see the segfault actually happens.
`dmesg | grep segfault | grep libQt5Core.so` gives me 20 entries
