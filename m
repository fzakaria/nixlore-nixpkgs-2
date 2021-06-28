From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway does not start with EGL_NOT_INITIALIZED error
Date: Mon, 28 Jun 2021 14:59:01 +0000
Message-ID: <128469.c869757391@nixpkgs.nixlore.dev>
In-Reply-To: <128469@nixpkgs.nixlore.dev>
References: <128469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128469#issuecomment-869757391
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another fix (for sway at least) is to set `wayland.windowManager.sway.package` to null and then enable the sway module in NixOS. Although form what I understand while this allows sway to work other programs depending on mesa can also break?
