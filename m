From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Mon, 24 Apr 2023 16:26:04 +0000
Message-ID: <191911.c1520481664@nixpkgs.nixlore.dev>
In-Reply-To: <191911@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#issuecomment-1520481664
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this to work, I had to add `hardware.uinput.enable = true;` and put myself into `uinput` group rather than into `input`.
