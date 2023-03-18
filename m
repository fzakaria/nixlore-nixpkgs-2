From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fractal-next breaks on startup
Date: Sat, 18 Mar 2023 15:22:01 +0000
Message-ID: <219216.c1474877215@nixpkgs.nixlore.dev>
In-Reply-To: <219216@nixpkgs.nixlore.dev>
References: <219216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219216#issuecomment-1474877215
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seems to be if the #216770 is closed as I can still reproduce it.

Yes, it is the same issue mentioned in https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1434912211. It was caused by Rust 1.67 update and all apps using gtk-rs (or at least those using templates, which the majority does) are broken. The only fix is updating the gtk-rs dependency in each of the apps.
