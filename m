From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: add previously implicit dependency to rbw
Date: Sat, 29 Apr 2023 15:54:08 +0000
Message-ID: <228877.c1528817542@nixpkgs.nixlore.dev>
In-Reply-To: <228877@nixpkgs.nixlore.dev>
References: <228877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228877#issuecomment-1528817542
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that `wtype` is also required on GNOME on Wayland?

That's a different issue though. rofi-rbw supports multiple typing and clipboard "backends". It'll auto-choose what's installed. It's not clear to me how or if the derivation should choose one here. Probably it cannot. The issue I'm fixing here is a bit more fundamental, as rbw is a mandatory dependency and the program will completely fail without it.
