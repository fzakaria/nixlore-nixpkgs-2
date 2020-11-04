From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Wed, 04 Nov 2020 17:05:51 +0000
Message-ID: <101297.c721856664@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-721856664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line is weird though, there is only one dereference so it looks like `xdp_impl_settings_call_read_all_sync` returns `false` but does not set an error?

https://github.com/flatpak/xdg-desktop-portal/blob/1.8.0/src/settings.c#L73
