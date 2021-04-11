From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmk_firmware Broken in NixOS 20.09
Date: Sun, 11 Apr 2021 23:43:34 +0000
Message-ID: <117077.c817394046@nixpkgs.nixlore.dev>
In-Reply-To: <117077@nixpkgs.nixlore.dev>
References: <117077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117077#issuecomment-817394046
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `broken = true;` on stable. After all, it was effectively dropped on master (https://github.com/NixOS/nixpkgs/pull/118324).

Abandon it and use `qmk_cli` impurely. Or you can appeal to the official docker images. 

Indeed this software is not meant to be compiled and installed as a normal package.
