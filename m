From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Tue, 11 Jan 2022 07:54:42 +0000
Message-ID: <154308.c1009682936@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1009682936
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `$ nix build -f. bash --argstr system armv7l-linux` built successfully from 07e6e9d92f38f5b1064aca4fa3083852dd7b81b6  (`Tue Jan 11 08:41:46 2022 +0100`).

Now I'm trying your version: cb372c3b8880e504b06946e8fb2ca9777c685505  (`Sat Dec 25 13:07:40 2021 +0800`)
