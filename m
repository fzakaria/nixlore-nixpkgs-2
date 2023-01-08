From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pw-viz: 0.1.0 -> 0.2.0
Date: Sun, 08 Jan 2023 17:38:40 +0000
Message-ID: <209590.c1374888593@nixpkgs.nixlore.dev>
In-Reply-To: <209590@nixpkgs.nixlore.dev>
References: <209590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209590#issuecomment-1374888593
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added libxkbcommon, hopefully it will work now

It works, now thanks!
For some reason it spams hundred of times `[winit::platform_impl::platform::wayland::seat::pointer] Failed to set cursor to Default`.
Probably related to this: https://github.com/rust-windowing/winit/issues/1988
