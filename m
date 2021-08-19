From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 19 Aug 2021 03:24:56 +0000
Message-ID: <130380.c901579960@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-901579960
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/elementary/wingpanel/pull/407 is merged, I think ~~full~~ initial support for Mutter 40 should be provided.

Just did some initial work for this: https://github.com/bobby285271/nixpkgs/tree/withmutter40, feel free to test this using a VM, ~~we may probably ship this when `gala` `wingpanel` `elementary-greeter` all have new stable release and no critical issues are found (maybe do this in another PR).~~ maybe not ship this in a short period.

Update: I can reproduce this https://github.com/elementary/gala/pull/980#issuecomment-891089087.
