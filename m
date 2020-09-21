From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam segfaults on specific hardware (though it works under Fedora)
Date: Mon, 21 Sep 2020 10:04:42 +0000
Message-ID: <98362.c696019635@nixpkgs.nixlore.dev>
In-Reply-To: <98362@nixpkgs.nixlore.dev>
References: <98362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98362#issuecomment-696019635
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! Fixed it by replacing `DefaultDepth 30` to `DefaultDepth 24`.
Thanks to [Arch Wiki](https://wiki.archlinux.org/index.php/AMDGPU) (see *“Xorg or applications will not start”*).
Both Steam and SOMA are working fine now.
